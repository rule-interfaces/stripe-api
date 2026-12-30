public import Stripe_Calls_1

extension Stripe.Path {
    public struct V2: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var v2: Stripe.Path.V2 { .init(contract: contract) }
}

extension Stripe.Path.V2 {
    public struct Billing: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2 {
    public var billing: Stripe.Path.V2.Billing { .init(contract: contract) }
}
