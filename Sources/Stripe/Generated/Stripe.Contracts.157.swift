public import Stripe_Calls_1
public import Stripe_Contracts_4
public import Stripe_Types

extension Stripe.Path.Invoice {
    public struct Lines: Sendable {
        package let contract: StripeContracts.API
        package let invoice: String
    }
}

extension Stripe.Path.Invoice {
    public var lines: Stripe.Path.Invoice.Lines { .init(contract: contract, invoice: invoice) }
}

extension Stripe.Path.Invoice.Lines {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts4.Invoices.Lines.Reply.List {
        try await self.contract.invoices.lines.list(
            invoice: self.invoice,
            StripeContracts4.Invoices.Lines.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }
}
