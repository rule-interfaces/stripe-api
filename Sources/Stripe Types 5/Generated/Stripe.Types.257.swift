public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentsPrimitivesPaymentRecordsApiResourcePaymentMethodLinkDetailsResourceFundingSources: Hashable, Sendable, JSON.Coded {
        public var card: Stripe.PaymentsPrimitivesPaymentRecordsApiResourcePaymentMethodLinkDetailsResourceFundingSourcesCard?
        public var type: String?

        public init(card: Stripe.PaymentsPrimitivesPaymentRecordsApiResourcePaymentMethodLinkDetailsResourceFundingSourcesCard? = nil, type: String? = nil) {
            self.card = card
            self.type = type
        }
    }
}
