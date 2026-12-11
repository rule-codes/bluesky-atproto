extension Bluesky.Atproto.Server {
    public struct Token: Sendable, Hashable {
        public let token: String

        public init(token: String) {
            self.token = token
        }
    }
}

extension Bluesky.Atproto.Server.Token {
    public init(_ bytes: [UInt8]) throws(Bluesky.Atproto.Unreadable) {
        self.init(token: try Bluesky.Atproto.Members(bytes).string("token"))
    }
}
