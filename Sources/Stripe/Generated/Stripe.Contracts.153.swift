public import Stripe_Calls_1
import Stripe_Contracts_4
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct InvoicePayment: Sendable {
        package let contract: StripeContracts.API
        package let invoicePayment: String
    }
}

extension Stripe.Path {
    public func invoicePayment(_ invoicePayment: String) -> Stripe.Path.InvoicePayment { .init(contract: contract, invoicePayment: invoicePayment) }
}

extension Stripe.Path.InvoicePayment {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.InvoicePayment {
        try await self.contract.invoicePayments.get(invoicePayment: self.invoicePayment, StripeContracts4.InvoicePayments.Request.GetQuery(expand: expand))
    }
}
