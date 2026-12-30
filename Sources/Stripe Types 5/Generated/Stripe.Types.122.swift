public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopupResourcePaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var usBankAccount: Stripe.TopupResourceUsBankAccount?

        public init(usBankAccount: Stripe.TopupResourceUsBankAccount? = nil) {
            self.usBankAccount = usBankAccount
        }
    }
}
