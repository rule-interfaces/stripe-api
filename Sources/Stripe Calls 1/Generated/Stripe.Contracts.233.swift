public import Stripe_Types

extension Stripe.Path.TestHelpers {
    public struct Treasury: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.TestHelpers {
    public var treasury: Stripe.Path.TestHelpers.Treasury { .init(contract: contract) }
}
