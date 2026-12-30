public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarValueListItem: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var createdBy: String
        public var id: String
        public var livemode: Bool
        public let object: Stripe.RadarValueListItem.Object
        public var value: String
        public var valueList: String

        public init(created: Int64, createdBy: String, id: String, livemode: Bool, value: String, valueList: String) {
            self.created = created
            self.createdBy = createdBy
            self.id = id
            self.livemode = livemode
            self.value = value
            self.valueList = valueList
            self.object = .radarValueListItem
        }

        private init(created: Int64, createdBy: String, id: String, livemode: Bool, object: Stripe.RadarValueListItem.Object, value: String, valueList: String) {
            self.created = created
            self.createdBy = createdBy
            self.id = id
            self.livemode = livemode
            self.object = object
            self.value = value
            self.valueList = valueList
        }
    }
}

extension Stripe.RadarValueListItem.Object {
    public var description: String { rawValue }
}

extension Stripe.RadarValueListItem {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case radarValueListItem = "radar.value_list_item"
    }
}
