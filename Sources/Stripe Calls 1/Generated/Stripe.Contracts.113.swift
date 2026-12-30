import Stripe_Contracts_5
public import Stripe_Types
public import Stripe_Types_1

extension Stripe.Path.Issuing {
    public struct Settlement: Sendable {
        package let contract: StripeContracts.API
        package let settlement: String
    }
}

extension Stripe.Path.Issuing {
    public func settlement(_ settlement: String) -> Stripe.Path.Issuing.Settlement { .init(contract: contract, settlement: settlement) }
}

extension Stripe.Path.Issuing.Settlement {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.IssuingSettlement {
        try await self.contract.issuing.settlements.get(settlement: self.settlement, StripeContracts5.Issuing.Settlements.Request.GetQuery(expand: expand))
    }

    public func update(expand: [String]? = nil, metadata: [String: String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.IssuingSettlement {
        try await self.contract.issuing.settlements.update(
            settlement: self.settlement,
            StripeContracts5.Issuing.Settlements.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts5.Issuing.Settlements.Request.Update(expand: expand, metadata: metadata)
        )
    }
}
