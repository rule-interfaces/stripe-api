import Stripe_Contracts_8
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path.Tax.Transactions {
    public struct CreateFromCalculation: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Tax.Transactions {
    public var createFromCalculation: Stripe.Path.Tax.Transactions.CreateFromCalculation { .init(contract: contract) }
}

extension Stripe.Path.Tax.Transactions.CreateFromCalculation {
    public func create(
        calculation: String,
        reference: String,
        expand: [String]? = nil,
        metadata: [String: String]? = nil,
        postedAt: Int64? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TaxTransaction {
        try await self.contract.tax.transactions.createFromCalculation.create(
            StripeContracts8.Tax.Transactions.CreateFromCalculation.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Tax.Transactions.CreateFromCalculation.Request.Create(calculation: calculation, reference: reference, expand: expand, metadata: metadata, postedAt: postedAt)
        )
    }
}
