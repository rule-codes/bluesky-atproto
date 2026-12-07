extension Bluesky.ATProto {
    /// A timestamp identifier (TID specification): a 64-bit integer whose top bit is 0, whose next 53 bits are
    /// microseconds since 1970 and whose last 10 bits are a clock identifier, written as 13 characters of
    /// base32-sortable. It is the key of a record whose lexicon says `tid`.
    public struct TID: Sendable, Hashable, CustomStringConvertible {
        public let description: String

        /// The identifier for `microseconds` since 1970 on the clock `clock`. Only the low 53 bits of the first
        /// and the low 10 bits of the second are kept.
        public init(microseconds: UInt64, clock: UInt16) {
            let value = (microseconds & ((1 << 53) - 1)) << 10 | UInt64(clock & 0x3ff)
            let alphabet = Self.alphabet
            description = String(decoding: (0..<13).map { alphabet[Int((value >> (UInt64(12 - $0) * 5)) & 31)] }, as: UTF8.self)
        }

        /// The identifier `text` spells, or nil when it is not 13 characters of base32-sortable with the top bit 0.
        public init?(_ text: String) {
            let bytes = Array(text.utf8)
            guard bytes.count == 13, bytes.allSatisfy({ Self.alphabet.contains($0) }), Self.alphabet.prefix(16).contains(bytes[0]) else { return nil }
            description = text
        }
    }
}

extension Bluesky.ATProto.TID {
    /// The 32 characters of base32-sortable, in order of value.
    static let alphabet = Array("234567abcdefghijklmnopqrstuvwxyz".utf8)
}
