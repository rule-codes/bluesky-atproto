import IETF_RFC_8259

extension Bluesky.Atproto.Server.Session {
    /// The input of `com.atproto.server.createSession`: the account's handle or other identifier, and a password.
    /// For a program that is an app password, never the account's own.
    public struct Creation: Sendable, Hashable {
        public let identifier: String
        public let password: String

        public init(identifier: String, password: String) {
            self.identifier = identifier
            self.password = password
        }
    }
}

extension Bluesky.Atproto.Server.Session.Creation {
    /// The procedure's name; it is called with POST.
    public static let method = "com.atproto.server.createSession"

    /// The input as UTF-8 JSON.
    public var bytes: [UInt8] {
        IETF.RFC.`8259`.Encode.encode(["identifier": .string(identifier), "password": .string(password)])
    }
}
