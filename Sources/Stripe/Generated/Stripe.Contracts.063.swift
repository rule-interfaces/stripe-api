public import Stripe_Calls_1

extension Stripe.Path.V2 {
    public struct MoneyManagement: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2 {
    public var moneyManagement: Stripe.Path.V2.MoneyManagement { .init(contract: contract) }
}
