extension Bluesky.Atproto.Repo {
    public struct Record: Sendable, Hashable {
        public let uri: String
        public let cid: String

        public init(uri: String, cid: String) {
            self.uri = uri
            self.cid = cid
        }
    }
}

extension Bluesky.Atproto.Repo.Record {
    public init(_ bytes: [UInt8]) throws(Bluesky.Atproto.Unreadable) {
        let members = try Bluesky.Atproto.Members(bytes)
        self.init(uri: try members.string("uri"), cid: try members.string("cid"))
    }

    public init(did: Bluesky.Atproto.DID, collection: String, key: Bluesky.Atproto.TID, cid: String) {
        self.init(uri: "at://\(did)/\(collection)/\(key)", cid: cid)
    }
}
