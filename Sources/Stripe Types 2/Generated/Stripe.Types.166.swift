public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPagesCheckoutSessionCustomFieldsNumeric: Hashable, Sendable, JSON.Coded {
        public var defaultValue: String?
        public var maximumLength: Int64?
        public var minimumLength: Int64?
        public var value: String?

        public init(defaultValue: String? = nil, maximumLength: Int64? = nil, minimumLength: Int64? = nil, value: String? = nil) {
            self.defaultValue = defaultValue
            self.maximumLength = maximumLength
            self.minimumLength = minimumLength
            self.value = value
        }
    }
}
