public import Stripe_Calls_1

extension Stripe.Path.V2.TestHelpers {
    public struct MoneyManagement: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.TestHelpers {
    public var moneyManagement: Stripe.Path.V2.TestHelpers.MoneyManagement { .init(contract: contract) }
}
