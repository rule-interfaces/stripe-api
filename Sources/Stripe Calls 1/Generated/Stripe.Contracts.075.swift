public import Stripe_Types

extension Stripe.Path {
    public struct FinancialConnections: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var financialConnections: Stripe.Path.FinancialConnections { .init(contract: contract) }
}
