extension Bluesky.Atproto {
    public struct TID: Sendable, Hashable, CustomStringConvertible {
        public let description: String

        public init(microseconds: UInt64, clock: UInt16) {
            let value = (microseconds & ((1 << 53) - 1)) << 10 | UInt64(clock & 0x3ff)
            let alphabet = Self.alphabet
            description = String(unsafeUninitializedCapacity: 13) { buffer in
                for index in 0..<13 {
                    unsafe buffer[index] = alphabet[Int((value >> (UInt64(12 - index) * 5)) & 31)]
                }
                return 13
            }
        }

        public init?(_ text: String) {
            let bytes = text.utf8
            guard bytes.count == 13, bytes.allSatisfy({ Self.alphabet.contains($0) }), let first = bytes.first, Self.alphabet.prefix(16).contains(first)
            else { return nil }
            description = text
        }
    }
}

extension Bluesky.Atproto.TID {
    static let alphabet = Array("234567abcdefghijklmnopqrstuvwxyz".utf8)
}
