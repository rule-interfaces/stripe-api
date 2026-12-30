public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentProcessing: Hashable, Sendable, JSON.Coded {
        public let type: Stripe.PaymentIntentProcessing.TypeValue
        public var card: Stripe.PaymentIntentCardProcessing?

        public init(card: Stripe.PaymentIntentCardProcessing? = nil) {
            self.card = card
            self.type = .card
        }

        private init(type: Stripe.PaymentIntentProcessing.TypeValue, card: Stripe.PaymentIntentCardProcessing?) {
            self.type = type
            self.card = card
        }
    }
}

extension Stripe.PaymentIntentProcessing.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.PaymentIntentProcessing {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case card
    }
}
