public import Coder
public import Decimal
public import Stripe_Calls_1
public import Stripe_Contracts_4
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.Invoice {
    public struct LineItem: Sendable {
        package let contract: StripeContracts.API
        package let invoice: String
        package let lineItemId: String
    }
}

extension Stripe.Path.Invoice {
    public func lineItem(_ lineItemId: String) -> Stripe.Path.Invoice.LineItem { .init(contract: contract, invoice: invoice, lineItemId: lineItemId) }
}

extension Stripe.Path.Invoice.LineItem {
    public func update(
        amount: Int64? = nil,
        description: String? = nil,
        discountable: Bool? = nil,
        discounts: Stripe.Change<[StripeContracts4.Invoices.Lines.Request.Update.Discounts]>? = nil,
        expand: [String]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        period: StripeContracts4.Invoices.Lines.Request.Update.Period? = nil,
        priceData: StripeContracts4.Invoices.Lines.Request.Update.PriceData? = nil,
        pricing: StripeContracts4.Invoices.Lines.Request.Update.Pricing? = nil,
        quantity: Int64? = nil,
        quantityDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
        taxAmounts: Stripe.Change<[StripeContracts4.Invoices.Lines.Request.Update.TaxAmounts]>? = nil,
        taxRates: Stripe.Change<[String]>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.LineItem {
        try await self.contract.invoices.lines.update(
            invoice: self.invoice,
            lineItemId: self.lineItemId,
            StripeContracts4.Invoices.Lines.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.Invoices.Lines.Request.Update(
                amount: amount,
                description: description,
                discountable: discountable,
                discounts: discounts,
                expand: expand,
                metadata: metadata,
                period: period,
                priceData: priceData,
                pricing: pricing,
                quantity: quantity,
                quantityDecimal: quantityDecimal,
                taxAmounts: taxAmounts,
                taxRates: taxRates
            )
        )
    }
}
