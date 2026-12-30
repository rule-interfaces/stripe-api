public import Stripe_Calls_1
import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.Charge.Dispute {
    public struct Close: Sendable {
        package let contract: StripeContracts.API
        package let charge: String
    }
}

extension Stripe.Path.Charge.Dispute {
    public var close: Stripe.Path.Charge.Dispute.Close { .init(contract: contract, charge: charge) }
}

extension Stripe.Path.Charge.Dispute.Close {
    public func create(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.Dispute {
        try await self.contract.charges.dispute.close.create(
            charge: self.charge,
            StripeContracts3.Charges.Dispute.Close.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.Charges.Dispute.Close.Request.Create(expand: expand)
        )
    }
}
