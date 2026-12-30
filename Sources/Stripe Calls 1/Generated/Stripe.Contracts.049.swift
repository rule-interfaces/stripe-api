public import Stripe_Contracts_3
public import Stripe_Types

extension Stripe.Path.Climate {
    public struct Suppliers: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Climate {
    public var suppliers: Stripe.Path.Climate.Suppliers { .init(contract: contract) }
}

extension Stripe.Path.Climate.Suppliers {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts3.Climate.Suppliers.Reply.List {
        try await self.contract.climate.suppliers.list(StripeContracts3.Climate.Suppliers.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter))
    }
}
