public import Stripe_Contracts_4
public import Stripe_Types

extension Stripe.Path {
    public struct ExchangeRates: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var exchangeRates: Stripe.Path.ExchangeRates { .init(contract: contract) }
}

extension Stripe.Path.ExchangeRates {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts4.ExchangeRates.Reply.List {
        try await self.contract.exchangeRates.list(StripeContracts4.ExchangeRates.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter))
    }
}
