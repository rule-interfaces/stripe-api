public import Stripe_Types

extension Stripe.Path.TestHelpers.Treasury {
    public struct OutboundTransfers: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.TestHelpers.Treasury {
    public var outboundTransfers: Stripe.Path.TestHelpers.Treasury.OutboundTransfers { .init(contract: contract) }
}
