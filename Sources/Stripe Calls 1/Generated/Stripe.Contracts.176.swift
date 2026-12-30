public import Stripe_Contracts_8
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path.Tax.Transactions {
    public struct CreateReversal: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Tax.Transactions {
    public var createReversal: Stripe.Path.Tax.Transactions.CreateReversal { .init(contract: contract) }
}

extension Stripe.Path.Tax.Transactions.CreateReversal {
    public func create(
        mode: StripeContracts8.Tax.Transactions.CreateReversal.Request.Create.Mode,
        originalTransaction: String,
        reference: String,
        expand: [String]? = nil,
        flatAmount: Int64? = nil,
        lineItems: [StripeContracts8.Tax.Transactions.CreateReversal.Request.Create.LineItems]? = nil,
        metadata: [String: String]? = nil,
        shippingCost: StripeContracts8.Tax.Transactions.CreateReversal.Request.Create.ShippingCost? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TaxTransaction {
        try await self.contract.tax.transactions.createReversal.create(
            StripeContracts8.Tax.Transactions.CreateReversal.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Tax.Transactions.CreateReversal.Request.Create(
                mode: mode,
                originalTransaction: originalTransaction,
                reference: reference,
                expand: expand,
                flatAmount: flatAmount,
                lineItems: lineItems,
                metadata: metadata,
                shippingCost: shippingCost
            )
        )
    }
}
