public import Stripe_Contracts_8
public import Stripe_Types

extension Stripe.Path {
    public struct TaxCodes: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var taxCodes: Stripe.Path.TaxCodes { .init(contract: contract) }
}

extension Stripe.Path.TaxCodes {
    public func list(endingBefore: String? = nil, expand: [String]? = nil, limit: Int64? = nil, startingAfter: String? = nil) async throws(Stripe.Failure) -> StripeContracts8.TaxCodes.Reply.List {
        try await self.contract.taxCodes.list(StripeContracts8.TaxCodes.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter))
    }
}
