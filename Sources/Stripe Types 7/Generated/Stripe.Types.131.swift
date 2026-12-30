public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalReaderReaderResourceCollectPaymentMethodAction: Hashable, Sendable, JSON.Coded {
        public var paymentIntent: Stripe.Expandable<Stripe.PaymentIntent>
        public var collectConfig: Stripe.TerminalReaderReaderResourceCollectConfig?
        public var paymentMethod: Stripe.Indirect<Stripe.PaymentMethod>?

        public init(
            paymentIntent: Stripe.Expandable<Stripe.PaymentIntent>,
            collectConfig: Stripe.TerminalReaderReaderResourceCollectConfig? = nil,
            paymentMethod: Stripe.Indirect<Stripe.PaymentMethod>? = nil
        ) {
            self.paymentIntent = paymentIntent
            self.collectConfig = collectConfig
            self.paymentMethod = paymentMethod
        }
    }
}
