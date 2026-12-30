public import Stripe_Calls_1
import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.ApplicationFee.Refunds {
    public struct Item: Sendable {
        package let contract: StripeContracts.API
        package let fee: String
        package let id: String
    }
}

extension Stripe.Path.ApplicationFee.Refunds {
    public func callAsFunction(_ id: String) -> Stripe.Path.ApplicationFee.Refunds.Item { .init(contract: contract, fee: fee, id: id) }
}

extension Stripe.Path.ApplicationFee.Refunds.Item {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.FeeRefund {
        try await self.contract.applicationFees.refunds.get(fee: self.fee, id: self.id, StripeContracts2.ApplicationFees.Refunds.Request.GetQuery(expand: expand))
    }

    public func update(expand: [String]? = nil, metadata: Stripe.Change<[String: String]>? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.FeeRefund {
        try await self.contract.applicationFees.refunds.update(
            fee: self.fee,
            id: self.id,
            StripeContracts2.ApplicationFees.Refunds.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.ApplicationFees.Refunds.Request.Update(expand: expand, metadata: metadata)
        )
    }
}
