extension Bluesky.Atproto.Server {
    /// A signed token on behalf of the account, for one other service: the reply of
    /// `com.atproto.server.getServiceAuth`.
    public struct Token: Sendable, Hashable {
        public let token: String

        public init(token: String) {
            self.token = token
        }
    }
}

extension Bluesky.Atproto.Server.Token {
    /// The token that the JSON `bytes` spell.
    public init(_ bytes: [UInt8]) throws(Bluesky.Atproto.Unreadable) {
        self.init(token: try Bluesky.Atproto.Members(bytes).string("token"))
    }
}
