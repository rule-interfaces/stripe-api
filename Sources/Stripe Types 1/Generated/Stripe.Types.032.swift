public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedTestHelpersTestClock: Hashable, Sendable, JSON.Coded {
        public let deleted: Stripe.DeletedTestHelpersTestClock.Deleted
        public var id: String
        public let object: Stripe.DeletedTestHelpersTestClock.Object

        public init(id: String) {
            self.id = id
            self.deleted = .`true`
            self.object = .testHelpersTestClock
        }

        private init(deleted: Stripe.DeletedTestHelpersTestClock.Deleted, id: String, object: Stripe.DeletedTestHelpersTestClock.Object) {
            self.deleted = deleted
            self.id = id
            self.object = object
        }
    }
}

extension Stripe.DeletedTestHelpersTestClock.Deleted {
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

extension Stripe.DeletedTestHelpersTestClock.Object {
    public var description: String { rawValue }
}

extension Stripe.DeletedTestHelpersTestClock {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Stripe.DeletedTestHelpersTestClock {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case testHelpersTestClock = "test_helpers.test_clock"
    }
}
