extension Bluesky.ATProto.Repo {
    /// A record as its repository names it, the reply of `com.atproto.repo.createRecord` and
    /// `com.atproto.repo.getRecord`: its address, an `at://` URI of the account, the collection and the record
    /// key; and the content identifier of what it holds.
    public struct Record: Sendable, Hashable {
        public let uri: String
        public let cid: String

        public init(uri: String, cid: String) {
            self.uri = uri
            self.cid = cid
        }
    }
}

extension Bluesky.ATProto.Repo.Record {
    /// The record that the JSON `bytes` spell.
    public init(_ bytes: [UInt8]) throws(Bluesky.ATProto.Unreadable) {
        let members = try Bluesky.ATProto.Members(bytes)
        self.init(uri: try members.string("uri"), cid: try members.string("cid"))
    }

    /// The address of the record with `key` in `collection` of the account `did`.
    public init(did: Bluesky.ATProto.DID, collection: String, key: Bluesky.ATProto.TID, cid: String) {
        self.init(uri: "at://\(did)/\(collection)/\(key)", cid: cid)
    }
}
