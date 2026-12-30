public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedTerminalDeviceDeployGroup: Hashable, Sendable, JSON.Coded {
        public let deleted: Stripe.DeletedTerminalDeviceDeployGroup.Deleted
        public var id: String
        public let object: Stripe.DeletedTerminalDeviceDeployGroup.Object

        public init(id: String) {
            self.id = id
            self.deleted = .`true`
            self.object = .terminalDeviceDeployGroup
        }

        private init(deleted: Stripe.DeletedTerminalDeviceDeployGroup.Deleted, id: String, object: Stripe.DeletedTerminalDeviceDeployGroup.Object) {
            self.deleted = deleted
            self.id = id
            self.object = object
        }
    }
}

extension Stripe.DeletedTerminalDeviceDeployGroup.Deleted {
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

extension Stripe.DeletedTerminalDeviceDeployGroup.Object {
    public var description: String { rawValue }
}

extension Stripe.DeletedTerminalDeviceDeployGroup {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Stripe.DeletedTerminalDeviceDeployGroup {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case terminalDeviceDeployGroup = "terminal.device_deploy_group"
    }
}
