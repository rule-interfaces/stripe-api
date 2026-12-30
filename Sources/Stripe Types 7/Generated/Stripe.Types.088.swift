public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentLinksResourceAutomaticTax: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var liability: Stripe.ConnectAccountReference?

        public init(enabled: Bool, liability: Stripe.ConnectAccountReference? = nil) {
            self.enabled = enabled
            self.liability = liability
        }
    }
}
