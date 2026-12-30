public import Coder
public import ISO_4217
public import Stripe_Contracts_8
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path.Tax {
    public struct Calculations: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Tax {
    public var calculations: Stripe.Path.Tax.Calculations { .init(contract: contract) }
}

extension Stripe.Path.Tax.Calculations {
    public func create(
        currency: Coder::Coder.Text<ISO.`4217`.Code>,
        lineItems: [StripeContracts8.Tax.Calculations.Request.Create.LineItems],
        customer: String? = nil,
        customerDetails: StripeContracts8.Tax.Calculations.Request.Create.CustomerDetails? = nil,
        expand: [String]? = nil,
        shipFromDetails: StripeContracts8.Tax.Calculations.Request.Create.ShipFromDetails? = nil,
        shippingCost: StripeContracts8.Tax.Calculations.Request.Create.ShippingCost? = nil,
        taxDate: Int64? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TaxCalculation {
        try await self.contract.tax.calculations.create(
            StripeContracts8.Tax.Calculations.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Tax.Calculations.Request.Create(
                currency: currency,
                lineItems: lineItems,
                customer: customer,
                customerDetails: customerDetails,
                expand: expand,
                shipFromDetails: shipFromDetails,
                shippingCost: shippingCost,
                taxDate: taxDate
            )
        )
    }
}
