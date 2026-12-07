import Byte
public import IETF_RFC_8259

extension Bluesky.ATProto {
    /// The members of one JSON object of a reply, read by name. A null member reads as an absent one.
    public struct Members {
        let object: IETF.RFC.`8259`.Object

        /// The members of `value`, which must be an object.
        public init(_ value: IETF.RFC.`8259`.Value?, _ name: String = "") throws(Bluesky.ATProto.Unreadable) {
            guard let object = value?.object else { throw Bluesky.ATProto.Unreadable(name) }
            self.object = object
        }

        /// The members of the JSON object that `bytes` spell.
        public init(_ bytes: [UInt8]) throws(Bluesky.ATProto.Unreadable) {
            let value: IETF.RFC.`8259`.Value
            do throws(IETF.RFC.`8259`.Error) {
                value = try IETF.RFC.`8259`.Decode.parse(bytes.map(Byte.init(bitPattern:)))
            } catch {
                throw Bluesky.ATProto.Unreadable()
            }
            try self.init(value)
        }
    }
}

extension Bluesky.ATProto.Members {
    public subscript(_ name: String) -> IETF.RFC.`8259`.Value? {
        guard let value = object[name], !value.isNull else { return nil }
        return value
    }

    /// The string member `name`; a missing member or one of another kind is unreadable.
    public func string(_ name: String) throws(Bluesky.ATProto.Unreadable) -> String {
        guard let string = self[name]?.string else { throw Bluesky.ATProto.Unreadable(name) }
        return string
    }

    /// The whole-number member `name`; a missing member or one of another kind is unreadable.
    public func integer(_ name: String) throws(Bluesky.ATProto.Unreadable) -> Int {
        guard let integer = self[name]?.number?.int else { throw Bluesky.ATProto.Unreadable(name) }
        return integer
    }
}
