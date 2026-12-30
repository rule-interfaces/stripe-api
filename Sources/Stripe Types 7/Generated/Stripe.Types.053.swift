public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingCreditGrantsResourceBalanceDebit: Hashable, Sendable, JSON.Coded {
        public var amount: Stripe.BillingCreditGrantsResourceAmount
        public var type: Stripe.BillingCreditGrantsResourceBalanceDebit.TypeValue
        public var creditsApplied: Stripe.BillingCreditGrantsResourceBalanceCreditsApplied?

        public init(
            amount: Stripe.BillingCreditGrantsResourceAmount,
            type: Stripe.BillingCreditGrantsResourceBalanceDebit.TypeValue,
            creditsApplied: Stripe.BillingCreditGrantsResourceBalanceCreditsApplied? = nil
        ) {
            self.amount = amount
            self.type = type
            self.creditsApplied = creditsApplied
        }
    }
}

extension Stripe.BillingCreditGrantsResourceBalanceDebit.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "credits_applied": .creditsApplied
            case "credits_expired": .creditsExpired
            case "credits_voided": .creditsVoided
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creditsApplied: "credits_applied"
        case .creditsExpired: "credits_expired"
        case .creditsVoided: "credits_voided"
        case .other(let value): value
        }
    }
}

extension Stripe.BillingCreditGrantsResourceBalanceDebit {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creditsApplied
        case creditsExpired
        case creditsVoided
        case other(String)
    }
}
