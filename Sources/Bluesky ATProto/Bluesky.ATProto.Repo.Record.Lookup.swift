extension Bluesky.ATProto.Repo.Record {
    /// The parameters of `com.atproto.repo.getRecord`: the account, the collection and the record key. It needs
    /// no authentication. When no such record exists the server answers 400 with the error ``missing``.
    public struct Lookup: Sendable, Hashable {
        public let repo: Bluesky.ATProto.DID
        public let collection: String
        public let key: Bluesky.ATProto.TID

        public init(repo: Bluesky.ATProto.DID, collection: String, key: Bluesky.ATProto.TID) {
            self.repo = repo
            self.collection = collection
            self.key = key
        }
    }
}

extension Bluesky.ATProto.Repo.Record.Lookup {
    /// The query's name; it is called with GET.
    public static let method = "com.atproto.repo.getRecord"

    /// The error name of an answer that says there is no such record.
    public static let missing = "RecordNotFound"

    /// The parameters as a query string, without the question mark. A DID, a collection's name and a record key
    /// hold no character that a query must escape, except the DID's `%`, which stays as it is.
    public var query: String {
        "repo=\(repo)&collection=\(collection)&rkey=\(key)"
    }
}
