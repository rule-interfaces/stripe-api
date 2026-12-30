public import Coder
public import ISO_4217
public import Stripe_Contracts_9
public import Stripe_Types

extension Stripe.Path.TestHelpers.Treasury {
    public struct ReceivedDebits: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.TestHelpers.Treasury {
    public var receivedDebits: Stripe.Path.TestHelpers.Treasury.ReceivedDebits { .init(contract: contract) }
}

extension Stripe.Path.TestHelpers.Treasury.ReceivedDebits {
    public func create(
        amount: Int64,
        currency: Coder::Coder.Text<ISO.`4217`.Code>,
        financialAccount: String,
        description: String? = nil,
        expand: [String]? = nil,
        initiatingPaymentMethodDetails: StripeContracts9.TestHelpers.Treasury.ReceivedDebits.Request.Create.InitiatingPaymentMethodDetails? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TreasuryReceivedDebit {
        try await self.contract.testHelpers.treasury.receivedDebits.create(
            StripeContracts9.TestHelpers.Treasury.ReceivedDebits.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Treasury.ReceivedDebits.Request.Create(
                amount: amount,
                currency: currency,
                financialAccount: financialAccount,
                description: description,
                expand: expand,
                initiatingPaymentMethodDetails: initiatingPaymentMethodDetails
            )
        )
    }
}
