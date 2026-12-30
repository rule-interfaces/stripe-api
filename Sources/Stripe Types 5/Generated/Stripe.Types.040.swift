public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreditBalance: Hashable, Sendable, JSON.Coded {
        public var availableBalance: Stripe.BillingCreditGrantsResourceAmount
        public var ledgerBalance: Stripe.BillingCreditGrantsResourceAmount

        public init(availableBalance: Stripe.BillingCreditGrantsResourceAmount, ledgerBalance: Stripe.BillingCreditGrantsResourceAmount) {
            self.availableBalance = availableBalance
            self.ledgerBalance = ledgerBalance
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingCreditGrantsResourceApplicabilityConfig: Hashable, Sendable, JSON.Coded {
        public var scope: Stripe.BillingCreditGrantsResourceScope

        public init(scope: Stripe.BillingCreditGrantsResourceScope) {
            self.scope = scope
        }
    }
}
