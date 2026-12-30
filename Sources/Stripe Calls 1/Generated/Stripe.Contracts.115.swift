import Stripe_Contracts_5
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.Issuing {
    public struct Transaction: Sendable {
        package let contract: StripeContracts.API
        package let transaction: String
    }
}

extension Stripe.Path.Issuing {
    public func transaction(_ transaction: String) -> Stripe.Path.Issuing.Transaction { .init(contract: contract, transaction: transaction) }
}

extension Stripe.Path.Issuing.Transaction {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.IssuingTransaction {
        try await self.contract.issuing.transactions.get(transaction: self.transaction, StripeContracts5.Issuing.Transactions.Request.GetQuery(expand: expand))
    }

    public func update(expand: [String]? = nil, metadata: Stripe.Change<[String: String]>? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.IssuingTransaction {
        try await self.contract.issuing.transactions.update(
            transaction: self.transaction,
            StripeContracts5.Issuing.Transactions.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts5.Issuing.Transactions.Request.Update(expand: expand, metadata: metadata)
        )
    }
}
