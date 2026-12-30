public import Stripe_Calls_1

extension Stripe.Path.V2 {
    public struct TestHelpers: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2 {
    public var testHelpers: Stripe.Path.V2.TestHelpers { .init(contract: contract) }
}
