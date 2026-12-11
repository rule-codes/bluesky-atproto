extension Bluesky.Atproto.Repo.Record {
    public struct Lookup: Sendable, Hashable {
        public let repo: Bluesky.Atproto.DID
        public let collection: String
        public let key: Bluesky.Atproto.TID

        public init(repo: Bluesky.Atproto.DID, collection: String, key: Bluesky.Atproto.TID) {
            self.repo = repo
            self.collection = collection
            self.key = key
        }
    }
}

extension Bluesky.Atproto.Repo.Record.Lookup {
    public static let method = "com.atproto.repo.getRecord"

    public static let missing = "RecordNotFound"

    public var query: String {
        "repo=\(repo)&collection=\(collection)&rkey=\(key)"
    }
}
