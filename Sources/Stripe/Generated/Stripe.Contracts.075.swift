public import Stripe_Calls_1

extension Stripe.Path.V2.MoneyManagement {
    public struct TestHelpers: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.MoneyManagement {
    public var testHelpers: Stripe.Path.V2.MoneyManagement.TestHelpers { .init(contract: contract) }
}
