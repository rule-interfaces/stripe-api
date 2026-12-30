public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuotesResourceSubscriptionDataSubscriptionData: Hashable, Sendable, JSON.Coded {
        public var billingMode: Stripe.QuotesResourceSubscriptionDataBillingMode?
        public var description: String?
        public var effectiveDate: Int64?
        public var metadata: [String: String]?
        public var trialPeriodDays: Int64?

        public init(
            billingMode: Stripe.QuotesResourceSubscriptionDataBillingMode? = nil,
            description: String? = nil,
            effectiveDate: Int64? = nil,
            metadata: [String: String]? = nil,
            trialPeriodDays: Int64? = nil
        ) {
            self.billingMode = billingMode
            self.description = description
            self.effectiveDate = effectiveDate
            self.metadata = metadata
            self.trialPeriodDays = trialPeriodDays
        }
    }
}
