public import Coder
public import ISO_4217
public import Stripe_Contracts_9
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.TestHelpers.Issuing.Transactions {
    public struct CreateUnlinkedRefund: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.TestHelpers.Issuing.Transactions {
    public var createUnlinkedRefund: Stripe.Path.TestHelpers.Issuing.Transactions.CreateUnlinkedRefund { .init(contract: contract) }
}

extension Stripe.Path.TestHelpers.Issuing.Transactions.CreateUnlinkedRefund {
    public func create(
        amount: Int64,
        card: String,
        currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
        expand: [String]? = nil,
        merchantData: StripeContracts9.TestHelpers.Issuing.Transactions.CreateUnlinkedRefund.Request.Create.MerchantData? = nil,
        purchaseDetails: StripeContracts9.TestHelpers.Issuing.Transactions.CreateUnlinkedRefund.Request.Create.PurchaseDetails? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.IssuingTransaction {
        try await self.contract.testHelpers.issuing.transactions.createUnlinkedRefund.create(
            StripeContracts9.TestHelpers.Issuing.Transactions.CreateUnlinkedRefund.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Issuing.Transactions.CreateUnlinkedRefund.Request.Create(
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
