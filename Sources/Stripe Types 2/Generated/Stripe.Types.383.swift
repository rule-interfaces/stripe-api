public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceInstallmentPlan: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceInstallmentPlan.TypeValue
        public var count: Int64?
        public var interval: String?

        public init(type: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceInstallmentPlan.TypeValue, count: Int64? = nil, interval: String? = nil) {
            self.type = type
            self.count = count
            self.interval = interval
        }
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceInstallmentPlan.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bonus": .bonus
            case "fixed_count": .fixedCount
            case "revolving": .revolving
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bonus: "bonus"
        case .fixedCount: "fixed_count"
        case .revolving: "revolving"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceInstallmentPlan {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bonus
        case fixedCount
        case revolving
        case other(String)
    }
}
