public import Stripe_Calls_1
import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.Charge {
    public struct Refund: Sendable {
        package let contract: StripeContracts.API
        package let charge: String
        package let refund: String
    }
}

extension Stripe.Path.Charge {
    public func refund(_ refund: String) -> Stripe.Path.Charge.Refund { .init(contract: contract, charge: charge, refund: refund) }
}

extension Stripe.Path.Charge.Refund {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.Refund {
        try await self.contract.charges.refunds.get(charge: self.charge, refund: self.refund, StripeContracts3.Charges.Refunds.Request.GetQuery(expand: expand))
    }

    public func update(expand: [String]? = nil, metadata: Stripe.Change<[String: String]>? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.Refund {
        try await self.contract.charges.refunds.update(
            charge: self.charge,
            refund: self.refund,
            StripeContracts3.Charges.Refunds.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.Charges.Refunds.Request.Update(expand: expand, metadata: metadata)
        )
    }
}
