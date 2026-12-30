public import Stripe_Calls_1
import Stripe_Contracts_4
public import Stripe_Types
public import Stripe_Types_1

extension Stripe.Path {
    public struct Template: Sendable {
        package let contract: StripeContracts.API
        package let template: String
    }
}

extension Stripe.Path {
    public func template(_ template: String) -> Stripe.Path.Template { .init(contract: contract, template: template) }
}

extension Stripe.Path.Template {
    public func get(expand: [String]? = nil, version: Int64? = nil) async throws(Stripe.Failure) -> Stripe.InvoiceRenderingTemplate {
        try await self.contract.invoiceRenderingTemplates.get(template: self.template, StripeContracts4.InvoiceRenderingTemplates.Request.GetQuery(expand: expand, version: version))
    }

    public func archive(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.InvoiceRenderingTemplate {
        try await self.contract.invoiceRenderingTemplates.archive(
            template: self.template,
            StripeContracts4.InvoiceRenderingTemplates.Request.ArchiveHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.InvoiceRenderingTemplates.Request.Archive(expand: expand)
        )
    }

    public func unarchive(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.InvoiceRenderingTemplate {
        try await self.contract.invoiceRenderingTemplates.unarchive(
            template: self.template,
            StripeContracts4.InvoiceRenderingTemplates.Request.UnarchiveHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.InvoiceRenderingTemplates.Request.Unarchive(expand: expand)
        )
    }
}
