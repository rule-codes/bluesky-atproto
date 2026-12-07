public import Bluesky

extension Bluesky {
    /// The AT Protocol, as its specifications at `https://atproto.com/specs` and its `com.atproto` lexicons
    /// describe it: requests and replies as types. Nothing here sends anything.
    public enum ATProto {}
}

extension Bluesky.ATProto {
    /// The path every XRPC method is called under, before its name (HTTP API specification).
    public static let prefix = "/xrpc/"
}
