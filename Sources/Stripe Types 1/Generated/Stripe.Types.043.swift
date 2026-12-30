public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingMeterResourceCustomerMappingSettings: Hashable, Sendable, JSON.Coded {
        public var eventPayloadKey: String
        public let type: Stripe.BillingMeterResourceCustomerMappingSettings.TypeValue

        public init(eventPayloadKey: String) {
            self.eventPayloadKey = eventPayloadKey
            self.type = .byId
        }

        private init(eventPayloadKey: String, type: Stripe.BillingMeterResourceCustomerMappingSettings.TypeValue) {
            self.eventPayloadKey = eventPayloadKey
            self.type = type
        }
    }
}

extension Stripe.BillingMeterResourceCustomerMappingSettings.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.BillingMeterResourceCustomerMappingSettings {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case byId = "by_id"
    }
}
