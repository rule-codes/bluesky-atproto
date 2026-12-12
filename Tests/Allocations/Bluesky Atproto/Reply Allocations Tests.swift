#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Bluesky_Atproto
    import Testing

    extension Allocations {
        static let failure = Array(#"{"error":"InvalidToken","message":"Token has expired"}"#.utf8)

        static let record = Array(#"{"uri":"at://did:plc:invented/app.bsky.feed.post/3kabcdefghij2","cid":"bafyreib"}"#.utf8)

        static let token = Array(#"{"token":"signed"}"#.utf8)

        static let session = Array(
            (#"{"accessJwt":"access","refreshJwt":"refresh","handle":"lantern.example","did":"did:plc:invented","emailConfirmed":true,"#
                + ##""didDoc":{"id":"did:plc:invented","service":[{"id":"#atproto_pds","type":"AtprotoPersonalDataServer","##
                + #""serviceEndpoint":"https://pds.example"}]},"active":true}"#).utf8
        )

        static let blob = Bluesky.Atproto.Repo.Blob(link: "bafkreibme22gw2h7y2h7tg2fhqotaqjucnbc24deqo72b6mkl2egezxhvy", type: "image/png", size: 4096)

        static let creation = Bluesky.Atproto.Server.Session.Creation(identifier: "lantern.example", password: "abcd-efgh-ijkl-mnop")

        @Test
        func `Bluesky.Atproto.Members.init(_:) parses a JSON object`() {
            Self.record("Bluesky.Atproto.Members.init(_:)", expected: 5) { Benchmark.consume(try? Bluesky.Atproto.Members(Self.failure)) }
        }

        @Test
        func `Bluesky.Atproto.Failure.init(_:) reads an error reply`() {
            Self.record("Bluesky.Atproto.Failure.init(_:)", expected: 5) { Benchmark.consume(try? Bluesky.Atproto.Failure(Self.failure)) }
        }

        @Test
        func `Bluesky.Atproto.Repo.Record.init(_:) reads a record reply`() {
            Self.record("Bluesky.Atproto.Repo.Record.init(_:)", expected: 5) { Benchmark.consume(try? Bluesky.Atproto.Repo.Record(Self.record)) }
        }

        @Test
        func `Bluesky.Atproto.Server.Token.init(_:) reads a token reply`() {
            Self.record("Bluesky.Atproto.Server.Token.init(_:)", expected: 3) { Benchmark.consume(try? Bluesky.Atproto.Server.Token(Self.token)) }
        }

        @Test
        func `Bluesky.Atproto.Server.Session.init(_:) reads a session reply`() {
            Self.record("Bluesky.Atproto.Server.Session.init(_:)", expected: 21) {
                Benchmark.consume(try? Bluesky.Atproto.Server.Session(Self.session))
            }
        }

        @Test
        func `Bluesky.Atproto.Repo.Blob.json builds a JSON object`() {
            Self.record("Bluesky.Atproto.Repo.Blob.json", expected: 2) { Benchmark.consume(Self.blob.json) }
        }

        @Test
        func `Bluesky.Atproto.Server.Session.Creation.bytes encodes the input`() {
            Self.record("Bluesky.Atproto.Server.Session.Creation.bytes", expected: 5) { Benchmark.consume(Self.creation.bytes) }
        }

        @Test
        func `Bluesky.Atproto.TID.init(microseconds:clock:) writes a small string`() {
            Self.record("Bluesky.Atproto.TID.init(microseconds:clock:)", expected: 0) {
                Benchmark.consume(Bluesky.Atproto.TID(microseconds: 1_700_000_000_000_000, clock: 7))
            }
        }

        @Test
        func `Bluesky.Atproto.TID.init(_:) checks a small string`() {
            Self.record("Bluesky.Atproto.TID.init(_:)", expected: 0) { Benchmark.consume(Bluesky.Atproto.TID("3kabcdefghij2")) }
        }

        @Test
        func `Bluesky.Atproto.DID.init(_:) checks the text in place`() {
            Self.record("Bluesky.Atproto.DID.init(_:)", expected: 0) { Benchmark.consume(Bluesky.Atproto.DID("did:plc:ewvi7nxzyoun6zhxrhs64oiz")) }
        }
    }
#endif
