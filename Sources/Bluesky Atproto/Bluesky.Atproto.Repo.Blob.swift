public import IETF_RFC_8259

extension Bluesky.Atproto.Repo {
    public struct Blob: Sendable, Hashable {
        public let link: String
        public let type: String
        public let size: Int

        public init(link: String, type: String, size: Int) {
            self.link = link
            self.type = type
            self.size = size
        }
    }
}

extension Bluesky.Atproto.Repo.Blob {
    public init(_ value: IETF.RFC.`8259`.Value?) throws(Bluesky.Atproto.Unreadable) {
        let members = try Bluesky.Atproto.Members(value, "blob")
        self.init(
            link: try Bluesky.Atproto.Members(members["ref"], "ref").string("$link"),
            type: try members.string("mimeType"),
            size: try members.integer("size")
        )
    }

    public var json: IETF.RFC.`8259`.Value {
        ["$type": "blob", "ref": ["$link": .string(link)], "mimeType": .string(type), "size": .number(.init(size))]
    }
}
