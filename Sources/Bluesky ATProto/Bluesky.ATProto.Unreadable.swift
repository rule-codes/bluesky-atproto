extension Bluesky.Atproto {
    /// A reply that is not what its lexicon says: not JSON, or without a required member.
    public struct Unreadable: Swift.Error, Sendable, Equatable {
        /// The member that is missing or of another kind; empty when the reply is not a JSON object.
        public let member: String

        public init(_ member: String = "") {
            self.member = member
        }
    }
}
