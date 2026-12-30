public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingCreditGrantsResourceAmount: Hashable, Sendable, JSON.Coded {
        public let type: Stripe.BillingCreditGrantsResourceAmount.TypeValue
        public var monetary: Stripe.BillingCreditGrantsResourceMonetaryAmount?

        public init(monetary: Stripe.BillingCreditGrantsResourceMonetaryAmount? = nil) {
            self.monetary = monetary
            self.type = .monetary
        }

        private init(type: Stripe.BillingCreditGrantsResourceAmount.TypeValue, monetary: Stripe.BillingCreditGrantsResourceMonetaryAmount?) {
            self.type = type
            self.monetary = monetary
        }
    }
}

extension Stripe.BillingCreditGrantsResourceAmount.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.BillingCreditGrantsResourceAmount {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case monetary
    }
}
