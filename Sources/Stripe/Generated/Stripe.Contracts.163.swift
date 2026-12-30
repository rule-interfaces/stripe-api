public import Stripe_Calls_1
import Stripe_Contracts_5
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct PaymentAttemptRecord: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path {
    public func paymentAttemptRecord(_ id: String) -> Stripe.Path.PaymentAttemptRecord { .init(contract: contract, id: id) }
}

extension Stripe.Path.PaymentAttemptRecord {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.PaymentAttemptRecord {
        try await self.contract.paymentAttemptRecords.get(id: self.id, StripeContracts5.PaymentAttemptRecords.Request.GetQuery(expand: expand))
    }
}
