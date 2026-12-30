public import Stripe_Types

extension Stripe.Path.TestHelpers.Treasury {
    public struct OutboundPayments: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.TestHelpers.Treasury {
    public var outboundPayments: Stripe.Path.TestHelpers.Treasury.OutboundPayments { .init(contract: contract) }
}
