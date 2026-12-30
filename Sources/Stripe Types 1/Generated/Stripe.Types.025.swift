public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedRadarValueListItem: Hashable, Sendable, JSON.Coded {
        public let deleted: Stripe.DeletedRadarValueListItem.Deleted
        public var id: String
        public let object: Stripe.DeletedRadarValueListItem.Object

        public init(id: String) {
            self.id = id
            self.deleted = .`true`
            self.object = .radarValueListItem
        }

        private init(deleted: Stripe.DeletedRadarValueListItem.Deleted, id: String, object: Stripe.DeletedRadarValueListItem.Object) {
            self.deleted = deleted
            self.id = id
            self.object = object
        }
    }
}

extension Stripe.DeletedRadarValueListItem.Deleted {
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

extension Stripe.DeletedRadarValueListItem.Object {
    public var description: String { rawValue }
}

extension Stripe.DeletedRadarValueListItem {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Stripe.DeletedRadarValueListItem {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case radarValueListItem = "radar.value_list_item"
    }
}
