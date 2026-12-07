import Bluesky_Atproto
import Byte
import IETF_RFC_8259
import Testing

@Suite
struct `Bluesky.Atproto Tests` {
    static func text(_ bytes: [UInt8]) -> String { String(decoding: bytes, as: UTF8.self) }

    @Test
    func `a TID is 13 characters of base32-sortable: zero, a known moment, and the specification's examples`() throws {
        #expect(Bluesky.Atproto.TID(microseconds: 0, clock: 0).description == "2222222222222")
        #expect(Bluesky.Atproto.TID(microseconds: 1, clock: 0).description == "2222222222322")
        #expect(Bluesky.Atproto.TID(microseconds: (1 << 53) - 1, clock: 1023).description == "bzzzzzzzzzzzz")
        let moment = Bluesky.Atproto.TID(microseconds: 1_795_000_000_000_000, clock: 7)
        #expect(Bluesky.Atproto.TID(moment.description) == moment)
        #expect(moment.description < Bluesky.Atproto.TID(microseconds: 1_795_000_000_000_001, clock: 7).description)
        for valid in ["3jzfcijpj2z2a", "7777777777777", "3zzzzzzzzzzzz", "2222222222222"] {
            #expect(Bluesky.Atproto.TID(valid) != nil)
        }
        for invalid in ["3jzfcijpj2z21", "0000000000000", "3JZFCIJPJ2Z2A", "3jzfcijpj2z2aa", "3jzfcijpj2z2", "222", "3jzf-cij-pj2z-2a", "zzzzzzzzzzzzz", "kjzfcijpj2z2a"] {
            #expect(Bluesky.Atproto.TID(invalid) == nil)
        }
    }

    @Test
    func `a DID is did, a lowercase method and an identifier`() {
        #expect(Bluesky.Atproto.DID("did:plc:z72i7hdynmk6r22z27h6tvur")?.description == "did:plc:z72i7hdynmk6r22z27h6tvur")
        #expect(Bluesky.Atproto.DID("did:web:blueskyweb.xyz") != nil)
        for invalid in ["did:METHOD:val", "did:m123:val", "DID:method:val", "did:method:", "did:method:val/two", "did:method:val%", "plain", "did:method"] {
            #expect(Bluesky.Atproto.DID(invalid) == nil)
        }
    }

    @Test
    func `createSession: the input names the identifier and the password, and the reply reads back with the account's server`() throws {
        let input = Bluesky.Atproto.Server.Session.Creation(identifier: "lantern.example", password: "abcd-efgh-ijkl-mnop")
        #expect(Self.text(input.bytes) == #"{"identifier":"lantern.example","password":"abcd-efgh-ijkl-mnop"}"#)
        #expect(Bluesky.Atproto.Server.Session.Creation.method == "com.atproto.server.createSession")
        let reply = #"""
            {"accessJwt":"access","refreshJwt":"refresh","handle":"lantern.example","did":"did:plc:invented","emailConfirmed":true,
             "didDoc":{"id":"did:plc:invented","service":[{"id":"#other","type":"X","serviceEndpoint":"https://other.example"},
             {"id":"#atproto_pds","type":"AtprotoPersonalDataServer","serviceEndpoint":"https://pds.example"}]},"active":true}
            """#
        let session = try Bluesky.Atproto.Server.Session(Array(reply.utf8))
        let did = try #require(Bluesky.Atproto.DID("did:plc:invented"))
        #expect(session == .init(did: did, handle: "lantern.example", access: "access", refresh: "refresh", confirmed: true, server: "https://pds.example"))
        let bare = try Bluesky.Atproto.Server.Session(Array(#"{"accessJwt":"a","refreshJwt":"r","handle":"h.example","did":"did:plc:invented"}"#.utf8))
        #expect(bare.server == nil && bare.confirmed == nil)
        #expect(throws: Bluesky.Atproto.Unreadable("accessJwt")) { try Bluesky.Atproto.Server.Session(Array(#"{"refreshJwt":"r","handle":"h","did":"did:plc:x"}"#.utf8)) }
        #expect(throws: Bluesky.Atproto.Unreadable("")) { try Bluesky.Atproto.Server.Session(Array("not json".utf8)) }
    }

    @Test
    func `getServiceAuth: the parameters name the audience, the end and the method, and the reply is the token`() throws {
        let audience = try #require(Bluesky.Atproto.DID("did:web:pds.example"))
        let bound = Bluesky.Atproto.Server.Token.Request(audience: audience, method: "com.atproto.repo.uploadBlob", expiry: 1_795_001_800)
        #expect(bound.query == "aud=did:web:pds.example&exp=1795001800&lxm=com.atproto.repo.uploadBlob")
        #expect(Bluesky.Atproto.Server.Token.Request(audience: audience).query == "aud=did:web:pds.example")
        #expect(try Bluesky.Atproto.Server.Token(Array(#"{"token":"signed"}"#.utf8)).token == "signed")
    }

    @Test
    func `createRecord: the input carries the account, the collection, the chosen key and the record; the reply is the record's address`() throws {
        let did = try #require(Bluesky.Atproto.DID("did:plc:invented"))
        let key = Bluesky.Atproto.TID(microseconds: 1_795_000_000_000_000, clock: 7)
        let input = Bluesky.Atproto.Repo.Record.Creation(repo: did, collection: "app.example.note", key: key, record: ["$type": "app.example.note", "text": "hello"])
        #expect(Self.text(input.bytes) == #"{"repo":"did:plc:invented","collection":"app.example.note","rkey":"\#(key)","record":{"$type":"app.example.note","text":"hello"}}"#)
        let keyless = Bluesky.Atproto.Repo.Record.Creation(repo: did, collection: "app.example.note", record: ["$type": "app.example.note"])
        #expect(Self.text(keyless.bytes) == #"{"repo":"did:plc:invented","collection":"app.example.note","record":{"$type":"app.example.note"}}"#)
        let reply = try Bluesky.Atproto.Repo.Record(Array(#"{"uri":"at://did:plc:invented/app.example.note/\#(key)","cid":"bafyinvented","validationStatus":"valid"}"#.utf8))
        #expect(reply == Bluesky.Atproto.Repo.Record(did: did, collection: "app.example.note", key: key, cid: "bafyinvented"))
        #expect(Bluesky.Atproto.Repo.Record.Lookup(repo: did, collection: "app.example.note", key: key).query == "repo=did:plc:invented&collection=app.example.note&rkey=\(key)")
    }

    @Test
    func `a blob reads from and writes to the JSON a record holds`() throws {
        let json = #"{"$type":"blob","ref":{"$link":"bafkreiinvented"},"mimeType":"video/mp4","size":760898}"#
        let blob = try Bluesky.Atproto.Repo.Blob(try IETF.RFC.`8259`.Decode.parse(Array(json.utf8).map(Byte.init(bitPattern:))))
        #expect(blob == .init(link: "bafkreiinvented", type: "video/mp4", size: 760898))
        #expect(Self.text(IETF.RFC.`8259`.Encode.encode(blob.json)) == json)
        #expect(throws: Bluesky.Atproto.Unreadable("ref")) { try Bluesky.Atproto.Repo.Blob(["mimeType": "video/mp4", "size": 1]) }
    }

    @Test
    func `a failure reads its error name and its message`() throws {
        #expect(try Bluesky.Atproto.Failure(Array(#"{"error":"RecordNotFound","message":"Could not locate record"}"#.utf8)) == .init(error: "RecordNotFound", message: "Could not locate record"))
        #expect(try Bluesky.Atproto.Failure(Array(#"{"error":"ExpiredToken"}"#.utf8)).message.isEmpty)
        #expect(Bluesky.Atproto.Repo.Record.Lookup.missing == "RecordNotFound")
    }
}
