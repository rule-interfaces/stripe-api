public import Stripe_Types

extension Stripe.Path.TestHelpers.Treasury {
    public struct InboundTransfers: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.TestHelpers.Treasury {
    public var inboundTransfers: Stripe.Path.TestHelpers.Treasury.InboundTransfers { .init(contract: contract) }
}
