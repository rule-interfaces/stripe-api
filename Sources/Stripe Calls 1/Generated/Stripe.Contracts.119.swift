public import Stripe_Contracts_5
public import Stripe_Types

extension Stripe.Path {
    public struct PaymentAttemptRecords: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var paymentAttemptRecords: Stripe.Path.PaymentAttemptRecords { .init(contract: contract) }
}

extension Stripe.Path.PaymentAttemptRecords {
    public func list(
        paymentRecord: String,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts5.PaymentAttemptRecords.Reply.List {
        try await self.contract.paymentAttemptRecords.list(
            StripeContracts5.PaymentAttemptRecords.Request.ListQuery(paymentRecord: paymentRecord, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }
}
