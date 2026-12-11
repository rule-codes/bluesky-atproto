import Byte
public import IETF_RFC_8259

extension Bluesky.Atproto {
    public struct Members {
        let object: IETF.RFC.`8259`.Object

        public init(_ value: IETF.RFC.`8259`.Value?, _ name: String = "") throws(Bluesky.Atproto.Unreadable) {
            guard let object = value?.object else { throw Bluesky.Atproto.Unreadable(name) }
            self.object = object
        }

        public init(_ bytes: [UInt8]) throws(Bluesky.Atproto.Unreadable) {
            let value: IETF.RFC.`8259`.Value
            do throws(IETF.RFC.`8259`.Error) {
                value = try IETF.RFC.`8259`.Decode.parse(bytes.map(Byte.init(bitPattern:)))
            } catch {
                throw Bluesky.Atproto.Unreadable()
            }
            try self.init(value)
        }
    }
}

extension Bluesky.Atproto.Members {
    public subscript(_ name: String) -> IETF.RFC.`8259`.Value? {
        guard let value = object[name], !value.isNull else { return nil }
        return value
    }

    public func string(_ name: String) throws(Bluesky.Atproto.Unreadable) -> String {
        guard let string = self[name]?.string else { throw Bluesky.Atproto.Unreadable(name) }
        return string
    }

    public func integer(_ name: String) throws(Bluesky.Atproto.Unreadable) -> Int {
        guard let integer = self[name]?.number?.int else { throw Bluesky.Atproto.Unreadable(name) }
        return integer
    }
}
