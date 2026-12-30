public import Stripe_Calls_1
import Stripe_Contracts_5
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct Mandate: Sendable {
        package let contract: StripeContracts.API
        package let mandate: String
    }
}

extension Stripe.Path {
    public func mandate(_ mandate: String) -> Stripe.Path.Mandate { .init(contract: contract, mandate: mandate) }
}

extension Stripe.Path.Mandate {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.Mandate {
        try await self.contract.mandates.get(mandate: self.mandate, StripeContracts5.Mandates.Request.GetQuery(expand: expand))
    }
}
