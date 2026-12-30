public import Stripe_Contracts_4
public import Stripe_Types

extension Stripe.Path {
    public struct InvoicePayments: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var invoicePayments: Stripe.Path.InvoicePayments { .init(contract: contract) }
}

extension Stripe.Path.InvoicePayments {
    public func list(
        created: StripeContracts4.InvoicePayments.Request.ListQuery.Created? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        invoice: String? = nil,
        limit: Int64? = nil,
        payment: StripeContracts4.InvoicePayments.Request.ListQuery.Payment? = nil,
        startingAfter: String? = nil,
        status: StripeContracts4.InvoicePayments.Request.ListQuery.Status? = nil
    ) async throws(Stripe.Failure) -> StripeContracts4.InvoicePayments.Reply.List {
        try await self.contract.invoicePayments.list(
            StripeContracts4.InvoicePayments.Request.ListQuery(
                created: created,
                endingBefore: endingBefore,
                expand: expand,
                invoice: invoice,
                limit: limit,
                payment: payment,
                startingAfter: startingAfter,
                status: status
            )
        )
    }
}
