extension Bluesky.Atproto {
    public struct TID: Sendable, Hashable, CustomStringConvertible {
        public let description: String

        public init(microseconds: UInt64, clock: UInt16) {
            let value = (microseconds & ((1 << 53) - 1)) << 10 | UInt64(clock & 0x3ff)
            let alphabet = Self.alphabet
            description = String(decoding: (0..<13).map { alphabet[Int((value >> (UInt64(12 - $0) * 5)) & 31)] }, as: UTF8.self)
        }

        public init?(_ text: String) {
            let bytes = Array(text.utf8)
            guard bytes.count == 13, bytes.allSatisfy({ Self.alphabet.contains($0) }), Self.alphabet.prefix(16).contains(bytes[0]) else { return nil }
            description = text
        }
    }
}

extension Bluesky.Atproto.TID {
    static let alphabet = Array("234567abcdefghijklmnopqrstuvwxyz".utf8)
}
