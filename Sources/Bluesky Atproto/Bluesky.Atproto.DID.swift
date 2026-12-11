extension Bluesky.Atproto {
    public struct DID: Sendable, Hashable, CustomStringConvertible {
        public let description: String

        public init?(_ text: String) {
            let parts = text.split(separator: ":", maxSplits: 2, omittingEmptySubsequences: false)
            guard parts.count == 3, parts[0] == "did", text.utf8.count <= 2048 else { return nil }
            guard !parts[1].isEmpty, parts[1].utf8.allSatisfy({ $0 >= UInt8(ascii: "a") && $0 <= UInt8(ascii: "z") }) else { return nil }
            guard !parts[2].isEmpty, parts[2].last != ":", parts[2].last != "%" else { return nil }
            guard parts[2].utf8.allSatisfy({ Self.admits($0) }) else { return nil }
            description = text
        }
    }
}

extension Bluesky.Atproto.DID {
    static func admits(_ byte: UInt8) -> Bool {
        switch byte {
        case UInt8(ascii: "a")...UInt8(ascii: "z"), UInt8(ascii: "A")...UInt8(ascii: "Z"), UInt8(ascii: "0")...UInt8(ascii: "9"): true
        case UInt8(ascii: "."), UInt8(ascii: "_"), UInt8(ascii: ":"), UInt8(ascii: "%"), UInt8(ascii: "-"): true
        default: false
        }
    }
}
