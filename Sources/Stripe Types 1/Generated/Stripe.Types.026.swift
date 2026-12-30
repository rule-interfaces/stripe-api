public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedRadarValueList: Hashable, Sendable, JSON.Coded {
        public let deleted: Stripe.DeletedRadarValueList.Deleted
        public var id: String
        public let object: Stripe.DeletedRadarValueList.Object

        public init(id: String) {
            self.id = id
            self.deleted = .`true`
            self.object = .radarValueList
        }

        private init(deleted: Stripe.DeletedRadarValueList.Deleted, id: String, object: Stripe.DeletedRadarValueList.Object) {
            self.deleted = deleted
            self.id = id
            self.object = object
        }
    }
}

extension Stripe.DeletedRadarValueList.Deleted {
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

extension Stripe.DeletedRadarValueList.Object {
    public var description: String { rawValue }
}

extension Stripe.DeletedRadarValueList {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Stripe.DeletedRadarValueList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case radarValueList = "radar.value_list"
    }
}
