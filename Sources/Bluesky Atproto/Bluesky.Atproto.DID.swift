extension Bluesky.Atproto {
    public struct DID: Sendable, Hashable, CustomStringConvertible {
        public let description: String

        public init?(_ text: String) {
            let bytes = text.utf8
            guard bytes.count <= 2048,
                let first = bytes.firstIndex(of: UInt8(ascii: ":")),
                bytes[..<first].elementsEqual("did".utf8)
            else { return nil }
            let rest = bytes[bytes.index(after: first)...]
            guard let second = rest.firstIndex(of: UInt8(ascii: ":")) else { return nil }
            let method = rest[..<second]
            let identifier = rest[rest.index(after: second)...]
            guard !method.isEmpty, method.allSatisfy({ $0 >= UInt8(ascii: "a") && $0 <= UInt8(ascii: "z") }) else { return nil }
            guard let last = identifier.last, last != UInt8(ascii: ":"), last != UInt8(ascii: "%") else { return nil }
            guard identifier.allSatisfy({ Self.admits($0) }) else { return nil }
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
