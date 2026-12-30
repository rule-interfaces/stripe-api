public import Coder
public import Decimal
public import ISO_4217
public import Stripe_Contracts_4
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct Invoiceitems: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var invoiceitems: Stripe.Path.Invoiceitems { .init(contract: contract) }
}

extension Stripe.Path.Invoiceitems {
    public func list(
        created: StripeContracts4.Invoiceitems.Request.ListQuery.Created? = nil,
        customer: String? = nil,
        customerAccount: String? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        invoice: String? = nil,
        limit: Int64? = nil,
        pending: Bool? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts4.Invoiceitems.Reply.List {
        try await self.contract.invoiceitems.list(
            StripeContracts4.Invoiceitems.Request.ListQuery(
                created: created,
                customer: customer,
                customerAccount: customerAccount,
                endingBefore: endingBefore,
                expand: expand,
                invoice: invoice,
                limit: limit,
                pending: pending,
                startingAfter: startingAfter
            )
        )
    }

    public func create(
        amount: Int64? = nil,
        currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
        customer: String? = nil,
        customerAccount: String? = nil,
        description: String? = nil,
        discountable: Bool? = nil,
        discounts: Stripe.Change<[StripeContracts4.Invoiceitems.Request.Create.Discounts]>? = nil,
        expand: [String]? = nil,
        invoice: String? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        period: StripeContracts4.Invoiceitems.Request.Create.Period? = nil,
        priceData: StripeContracts4.Invoiceitems.Request.Create.PriceData? = nil,
        pricing: StripeContracts4.Invoiceitems.Request.Create.Pricing? = nil,
        quantity: Int64? = nil,
        quantityDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
        subscription: String? = nil,
        taxBehavior: StripeContracts4.Invoiceitems.Request.Create.TaxBehavior? = nil,
        taxCode: Stripe.Change<String>? = nil,
        taxRates: [String]? = nil,
        unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Invoiceitem {
        try await self.contract.invoiceitems.create(
            StripeContracts4.Invoiceitems.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.Invoiceitems.Request.Create(
                amount: amount,
                currency: currency,
                customer: customer,
                customerAccount: customerAccount,
                description: description,
                discountable: discountable,
                discounts: discounts,
                expand: expand,
                invoice: invoice,
                metadata: metadata,
                period: period,
                priceData: priceData,
                pricing: pricing,
                quantity: quantity,
                quantityDecimal: quantityDecimal,
                subscription: subscription,
                taxBehavior: taxBehavior,
                taxCode: taxCode,
                taxRates: taxRates,
                unitAmountDecimal: unitAmountDecimal
            )
        )
    }
}
