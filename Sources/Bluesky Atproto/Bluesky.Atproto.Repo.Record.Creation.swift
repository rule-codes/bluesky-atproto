public import IETF_RFC_8259

extension Bluesky.Atproto.Repo.Record {
    public struct Creation: Sendable, Hashable {
        public let repo: Bluesky.Atproto.DID
        public let collection: String
        public let key: Bluesky.Atproto.TID?
        public let record: IETF.RFC.`8259`.Value

        public init(repo: Bluesky.Atproto.DID, collection: String, key: Bluesky.Atproto.TID? = nil, record: IETF.RFC.`8259`.Value) {
            self.repo = repo
            self.collection = collection
            self.key = key
            self.record = record
        }
    }
}

extension Bluesky.Atproto.Repo.Record.Creation {
    public static let method = "com.atproto.repo.createRecord"

    public var bytes: [UInt8] {
        var members: [(key: String, value: IETF.RFC.`8259`.Value)] = [("repo", .string(repo.description)), ("collection", .string(collection))]
        if let key { members.append(("rkey", .string(key.description))) }
        members.append(("record", record))
        return IETF.RFC.`8259`.Encode.encode(.object(.init(members)))
    }
}
