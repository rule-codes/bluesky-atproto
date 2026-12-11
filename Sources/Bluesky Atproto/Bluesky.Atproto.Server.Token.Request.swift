extension Bluesky.Atproto.Server.Token {
    public struct Request: Sendable, Hashable {
        public let audience: Bluesky.Atproto.DID
        public let method: String?
        public let expiry: Int?

        public init(audience: Bluesky.Atproto.DID, method: String? = nil, expiry: Int? = nil) {
            self.audience = audience
            self.method = method
            self.expiry = expiry
        }
    }
}

extension Bluesky.Atproto.Server.Token.Request {
    public static let method = "com.atproto.server.getServiceAuth"

    public var query: String {
        var query = "aud=\(audience)"
        if let expiry { query += "&exp=\(expiry)" }
        if let method { query += "&lxm=\(method)" }
        return query
    }
}
