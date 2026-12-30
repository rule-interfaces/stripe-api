public import Stripe_Contracts_8
public import Stripe_Types

extension Stripe.Path.Tax.Calculation {
    public struct LineItems: Sendable {
        package let contract: StripeContracts.API
        package let calculation: String
    }
}

extension Stripe.Path.Tax.Calculation {
    public var lineItems: Stripe.Path.Tax.Calculation.LineItems { .init(contract: contract, calculation: calculation) }
}

extension Stripe.Path.Tax.Calculation.LineItems {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts8.Tax.Calculations.LineItems.Reply.List {
        try await self.contract.tax.calculations.lineItems.list(
            calculation: self.calculation,
            StripeContracts8.Tax.Calculations.LineItems.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }
}
