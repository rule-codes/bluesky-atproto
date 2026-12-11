import IETF_RFC_8259

extension Bluesky.Atproto.Server.Session {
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
    public static let method = "com.atproto.server.createSession"

    public var bytes: [UInt8] {
        IETF.RFC.`8259`.Encode.encode(["identifier": .string(identifier), "password": .string(password)])
    }
}
