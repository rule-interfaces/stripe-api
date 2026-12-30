public import Stripe_Contracts_4
public import Stripe_Types

extension Stripe.Path {
    public struct InvoiceRenderingTemplates: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var invoiceRenderingTemplates: Stripe.Path.InvoiceRenderingTemplates { .init(contract: contract) }
}

extension Stripe.Path.InvoiceRenderingTemplates {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil,
        status: StripeContracts4.InvoiceRenderingTemplates.Request.ListQuery.Status? = nil
    ) async throws(Stripe.Failure) -> StripeContracts4.InvoiceRenderingTemplates.Reply.List {
        try await self.contract.invoiceRenderingTemplates.list(
            StripeContracts4.InvoiceRenderingTemplates.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter, status: status)
        )
    }
}
