public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedTerminalLocation: Hashable, Sendable, JSON.Coded {
        public let deleted: Stripe.DeletedTerminalLocation.Deleted
        public var id: String
        public let object: Stripe.DeletedTerminalLocation.Object

        public init(id: String) {
            self.id = id
            self.deleted = .`true`
            self.object = .terminalLocation
        }

        private init(deleted: Stripe.DeletedTerminalLocation.Deleted, id: String, object: Stripe.DeletedTerminalLocation.Object) {
            self.deleted = deleted
            self.id = id
            self.object = object
        }
    }
}

extension Stripe.DeletedTerminalLocation.Deleted {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension Stripe.DeletedTerminalLocation.Object {
    public var description: String { rawValue }
}

extension Stripe.DeletedTerminalLocation {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Stripe.DeletedTerminalLocation {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case terminalLocation = "terminal.location"
    }
}
