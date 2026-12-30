public import Coder
public import ISO_4217
public import Stripe_Contracts_9
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.TestHelpers.Issuing.Transactions {
    public struct CreateForceCapture: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.TestHelpers.Issuing.Transactions {
    public var createForceCapture: Stripe.Path.TestHelpers.Issuing.Transactions.CreateForceCapture { .init(contract: contract) }
}

extension Stripe.Path.TestHelpers.Issuing.Transactions.CreateForceCapture {
    public func create(
        amount: Int64,
        card: String,
        currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
        expand: [String]? = nil,
        merchantData: StripeContracts9.TestHelpers.Issuing.Transactions.CreateForceCapture.Request.Create.MerchantData? = nil,
        purchaseDetails: StripeContracts9.TestHelpers.Issuing.Transactions.CreateForceCapture.Request.Create.PurchaseDetails? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.IssuingTransaction {
        try await self.contract.testHelpers.issuing.transactions.createForceCapture.create(
            StripeContracts9.TestHelpers.Issuing.Transactions.CreateForceCapture.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Issuing.Transactions.CreateForceCapture.Request.Create(
                amount: amount,
                card: card,
                currency: currency,
                expand: expand,
                merchantData: merchantData,
                purchaseDetails: purchaseDetails
            )
        )
    }
}
