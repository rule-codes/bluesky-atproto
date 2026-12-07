import IETF_RFC_8259

extension Bluesky.Atproto {
    /// The body of an unsuccessful answer (HTTP API specification, error responses): the error's type name and,
    /// when the server gives one, a description for people.
    public struct Failure: Sendable, Hashable {
        public let error: String
        public let message: String

        public init(error: String, message: String = "") {
            self.error = error
            self.message = message
        }
    }
}

extension Bluesky.Atproto.Failure {
    /// The failure that the JSON `bytes` spell.
    public init(_ bytes: [UInt8]) throws(Bluesky.Atproto.Unreadable) {
        let members = try Bluesky.Atproto.Members(bytes)
        self.init(error: try members.string("error"), message: members["message"]?.string ?? "")
    }
}
