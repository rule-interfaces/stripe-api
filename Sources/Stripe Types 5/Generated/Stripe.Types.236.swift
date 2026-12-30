public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsLinkFundingSource: Hashable, Sendable, JSON.Coded {
        public var card: Stripe.PaymentMethodDetailsLinkFundingSourceCard
        public let type: Stripe.PaymentMethodDetailsLinkFundingSource.TypeValue

        public init(card: Stripe.PaymentMethodDetailsLinkFundingSourceCard) {
            self.card = card
            self.type = .card
        }

        private init(card: Stripe.PaymentMethodDetailsLinkFundingSourceCard, type: Stripe.PaymentMethodDetailsLinkFundingSource.TypeValue) {
            self.card = card
            self.type = type
        }
    }
}

extension Stripe.PaymentMethodDetailsLinkFundingSource.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.PaymentMethodDetailsLinkFundingSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case card
    }
}
