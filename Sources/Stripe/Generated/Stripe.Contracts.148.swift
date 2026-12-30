public import Stripe_Calls_1
import Stripe_Contracts_4
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path {
    public struct Event: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path {
    public func event(_ id: String) -> Stripe.Path.Event { .init(contract: contract, id: id) }
}

extension Stripe.Path.Event {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.Event { try await self.contract.events.get(id: self.id, StripeContracts4.Events.Request.GetQuery(expand: expand)) }
}
