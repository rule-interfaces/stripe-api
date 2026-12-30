public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutSessionWalletOptions: Hashable, Sendable, JSON.Coded {
        public var link: Stripe.CheckoutLinkWalletOptions?

        public init(link: Stripe.CheckoutLinkWalletOptions? = nil) {
            self.link = link
        }
    }
}
