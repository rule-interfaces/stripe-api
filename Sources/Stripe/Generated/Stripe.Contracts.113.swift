public import Stripe_Calls_1
import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct ApplicationFee: Sendable {
        package let contract: StripeContracts.API
        package let fee: String
    }
}

extension Stripe.Path {
    public func applicationFee(_ fee: String) -> Stripe.Path.ApplicationFee { .init(contract: contract, fee: fee) }
}

extension Stripe.Path.ApplicationFee {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.ApplicationFee {
        try await self.contract.applicationFees.get(fee: self.fee, StripeContracts2.ApplicationFees.Request.GetQuery(expand: expand))
    }

    public func refund(amount: Int64? = nil, directive: String? = nil, expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.ApplicationFee {
        try await self.contract.applicationFees.refund(
            fee: self.fee,
            StripeContracts2.ApplicationFees.Request.RefundHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.ApplicationFees.Request.Refund(amount: amount, directive: directive, expand: expand)
        )
    }
}
