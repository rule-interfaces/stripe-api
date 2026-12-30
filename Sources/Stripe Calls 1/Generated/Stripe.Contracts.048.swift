public import Stripe_Contracts_3
public import Stripe_Types

extension Stripe.Path.Climate {
    public struct Products: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Climate {
    public var products: Stripe.Path.Climate.Products { .init(contract: contract) }
}

extension Stripe.Path.Climate.Products {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts3.Climate.Products.Reply.List {
        try await self.contract.climate.products.list(StripeContracts3.Climate.Products.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter))
    }
}
