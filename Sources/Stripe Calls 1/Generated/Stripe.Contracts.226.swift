import Stripe_Contracts_9
public import Stripe_Types
public import Stripe_Types_1

extension Stripe.Path.TestHelpers.Issuing {
    public struct Settlement: Sendable {
        package let contract: StripeContracts.API
        package let settlement: String
    }
}

extension Stripe.Path.TestHelpers.Issuing {
    public func settlement(_ settlement: String) -> Stripe.Path.TestHelpers.Issuing.Settlement { .init(contract: contract, settlement: settlement) }
}

extension Stripe.Path.TestHelpers.Issuing.Settlement {
    public func complete(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.IssuingSettlement {
        try await self.contract.testHelpers.issuing.settlements.complete(
            settlement: self.settlement,
            StripeContracts9.TestHelpers.Issuing.Settlements.Request.CompleteHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Issuing.Settlements.Request.Complete(expand: expand)
        )
    }
}
