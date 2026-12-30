public import Coder
public import ISO_4217
public import Stripe_Contracts_9
public import Stripe_Types

extension Stripe.Path.TestHelpers.Treasury {
    public struct ReceivedCredits: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.TestHelpers.Treasury {
    public var receivedCredits: Stripe.Path.TestHelpers.Treasury.ReceivedCredits { .init(contract: contract) }
}

extension Stripe.Path.TestHelpers.Treasury.ReceivedCredits {
    public func create(
        amount: Int64,
        currency: Coder::Coder.Text<ISO.`4217`.Code>,
        financialAccount: String,
        network: StripeContracts9.TestHelpers.Treasury.ReceivedCredits.Request.Create.Network,
        description: String? = nil,
        expand: [String]? = nil,
        initiatingPaymentMethodDetails: StripeContracts9.TestHelpers.Treasury.ReceivedCredits.Request.Create.InitiatingPaymentMethodDetails? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TreasuryReceivedCredit {
        try await self.contract.testHelpers.treasury.receivedCredits.create(
            StripeContracts9.TestHelpers.Treasury.ReceivedCredits.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Treasury.ReceivedCredits.Request.Create(
                amount: amount,
                currency: currency,
                financialAccount: financialAccount,
                network: network,
                description: description,
                expand: expand,
                initiatingPaymentMethodDetails: initiatingPaymentMethodDetails
            )
        )
    }
}
