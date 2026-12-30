public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalReaderReaderResourceConfirmPaymentIntentAction: Hashable, Sendable, JSON.Coded {
        public var paymentIntent: Stripe.Expandable<Stripe.PaymentIntent>
        public var confirmConfig: Stripe.TerminalReaderReaderResourceConfirmConfig?

        public init(paymentIntent: Stripe.Expandable<Stripe.PaymentIntent>, confirmConfig: Stripe.TerminalReaderReaderResourceConfirmConfig? = nil) {
            self.paymentIntent = paymentIntent
            self.confirmConfig = confirmConfig
        }
    }
}
