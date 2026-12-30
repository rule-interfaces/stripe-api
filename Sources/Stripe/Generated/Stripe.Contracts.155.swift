public import Coder
public import Decimal
public import Stripe_Calls_1
public import Stripe_Contracts_4
public import Stripe_Types
public import Stripe_Types_1
public import Stripe_Types_7

extension Stripe.Path {
    public struct Invoiceitem: Sendable {
        package let contract: StripeContracts.API
        package let invoiceitem: String
    }
}

extension Stripe.Path {
    public func invoiceitem(_ invoiceitem: String) -> Stripe.Path.Invoiceitem { .init(contract: contract, invoiceitem: invoiceitem) }
}

extension Stripe.Path.Invoiceitem {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.Invoiceitem {
        try await self.contract.invoiceitems.get(invoiceitem: self.invoiceitem, StripeContracts4.Invoiceitems.Request.GetQuery(expand: expand))
    }

    public func update(
        amount: Int64? = nil,
        description: String? = nil,
        discountable: Bool? = nil,
        discounts: Stripe.Change<[StripeContracts4.Invoiceitems.Request.Update.Discounts]>? = nil,
        expand: [String]? = nil,
        invoicingRules: String? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        period: StripeContracts4.Invoiceitems.Request.Update.Period? = nil,
        priceData: StripeContracts4.Invoiceitems.Request.Update.PriceData? = nil,
        pricing: StripeContracts4.Invoiceitems.Request.Update.Pricing? = nil,
        quantity: Int64? = nil,
        quantityDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
        taxBehavior: StripeContracts4.Invoiceitems.Request.Update.TaxBehavior? = nil,
        taxCode: Stripe.Change<String>? = nil,
        taxRates: Stripe.Change<[String]>? = nil,
        unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Invoiceitem {
        try await self.contract.invoiceitems.update(
            invoiceitem: self.invoiceitem,
            StripeContracts4.Invoiceitems.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.Invoiceitems.Request.Update(
                amount: amount,
                description: description,
                discountable: discountable,
                discounts: discounts,
                expand: expand,
                invoicingRules: invoicingRules,
                metadata: metadata,
                period: period,
                priceData: priceData,
                pricing: pricing,
                quantity: quantity,
                quantityDecimal: quantityDecimal,
                taxBehavior: taxBehavior,
                taxCode: taxCode,
                taxRates: taxRates,
                unitAmountDecimal: unitAmountDecimal
            )
        )
    }

    public func delete() async throws(Stripe.Failure) -> Stripe.DeletedInvoiceitem { try await self.contract.invoiceitems.delete(invoiceitem: self.invoiceitem) }
}
