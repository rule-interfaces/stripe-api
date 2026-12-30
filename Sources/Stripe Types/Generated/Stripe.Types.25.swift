public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5
public import Stripe_Types_7

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentLinksResourceSubscriptionData: Hashable, Sendable, JSON.Coded {
        public var invoiceSettings: Stripe.PaymentLinksResourceSubscriptionDataInvoiceSettings
        public var metadata: [String: String]
        public var description: String?
        public var trialPeriodDays: Int64?
        public var trialSettings: Stripe.SubscriptionsTrialsResourceTrialSettings?

        public init(
            invoiceSettings: Stripe.PaymentLinksResourceSubscriptionDataInvoiceSettings,
            metadata: [String: String],
            description: String? = nil,
            trialPeriodDays: Int64? = nil,
            trialSettings: Stripe.SubscriptionsTrialsResourceTrialSettings? = nil
        ) {
            self.invoiceSettings = invoiceSettings
            self.metadata = metadata
            self.description = description
            self.trialPeriodDays = trialPeriodDays
            self.trialSettings = trialSettings
        }
    }
}
