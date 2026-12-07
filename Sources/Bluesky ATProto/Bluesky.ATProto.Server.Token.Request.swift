extension Bluesky.Atproto.Server.Token {
    /// The parameters of `com.atproto.server.getServiceAuth`: the service the token is for, as a DID; the method
    /// it is bound to; and the moment it ends, in seconds since 1970. Without an end it lasts 60 seconds.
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
    /// The query's name; it is called with GET.
    public static let method = "com.atproto.server.getServiceAuth"

    /// The parameters as a query string, without the question mark. A DID and a method name hold no character
    /// that a query must escape, except the DID's `%`, which stays as it is.
    public var query: String {
        var query = "aud=\(audience)"
        if let expiry { query += "&exp=\(expiry)" }
        if let method { query += "&lxm=\(method)" }
        return query
    }
}
