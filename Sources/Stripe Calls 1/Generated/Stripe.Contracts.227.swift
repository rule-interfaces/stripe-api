import Stripe_Contracts_9
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.TestHelpers.Issuing {
    public struct Transaction: Sendable {
        package let contract: StripeContracts.API
        package let transaction: String
    }
}

extension Stripe.Path.TestHelpers.Issuing {
    public func transaction(_ transaction: String) -> Stripe.Path.TestHelpers.Issuing.Transaction { .init(contract: contract, transaction: transaction) }
}

extension Stripe.Path.TestHelpers.Issuing.Transaction {
    public func refund(expand: [String]? = nil, refundAmount: Int64? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.IssuingTransaction {
        try await self.contract.testHelpers.issuing.transactions.refund(
            transaction: self.transaction,
            StripeContracts9.TestHelpers.Issuing.Transactions.Request.RefundHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Issuing.Transactions.Request.Refund(expand: expand, refundAmount: refundAmount)
        )
    }
}
