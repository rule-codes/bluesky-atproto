extension Bluesky.Atproto {
    public struct Unreadable: Swift.Error, Sendable, Equatable {
        public let member: String

        public init(_ member: String = "") {
            self.member = member
        }
    }
}
