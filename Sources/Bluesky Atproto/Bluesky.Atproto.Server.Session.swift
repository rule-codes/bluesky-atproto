import IETF_RFC_8259

extension Bluesky.Atproto.Server {
    /// An authentication session, the reply of `com.atproto.server.createSession`: who the account is, the
    /// access token that authenticates requests for a few minutes, and the refresh token that renews it.
    public struct Session: Sendable, Hashable {
        public let did: Bluesky.Atproto.DID
        public let handle: String
        public let access: String
        public let refresh: String
        /// Whether the account's email address is confirmed, when the server says.
        public let confirmed: Bool?
        /// The address of the account's own data server, from the `#atproto_pds` service of its DID document,
        /// when the reply carries the document.
        public let server: String?

        public init(did: Bluesky.Atproto.DID, handle: String, access: String, refresh: String, confirmed: Bool? = nil, server: String? = nil) {
            self.did = did
            self.handle = handle
            self.access = access
            self.refresh = refresh
            self.confirmed = confirmed
            self.server = server
        }
    }
}

extension Bluesky.Atproto.Server.Session {
    /// The session that the JSON `bytes` spell.
    public init(_ bytes: [UInt8]) throws(Bluesky.Atproto.Unreadable) {
        let members = try Bluesky.Atproto.Members(bytes)
        guard let did = Bluesky.Atproto.DID(try members.string("did")) else { throw Bluesky.Atproto.Unreadable("did") }
        var server: String?
        for service in members["didDoc"]?["service"]?.array ?? [] {
            if let id = service["id"]?.string, id.hasSuffix("#atproto_pds"), let endpoint = service["serviceEndpoint"]?.string {
                server = endpoint
            }
        }
        self.init(
            did: did,
            handle: try members.string("handle"),
            access: try members.string("accessJwt"),
            refresh: try members.string("refreshJwt"),
            confirmed: members["emailConfirmed"]?.bool,
            server: server
        )
    }
}
