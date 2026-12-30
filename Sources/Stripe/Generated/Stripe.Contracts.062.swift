public import Stripe_Calls_1
import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.Core {
    public struct Event: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.V2.Core {
    public func event(_ id: String) -> Stripe.Path.V2.Core.Event { .init(contract: contract, id: id) }
}

extension Stripe.Path.V2.Core.Event {
    public func get() async throws(Stripe.Failure) -> Stripe.V2CoreEvent { try await self.contract.v2.core.events.get(id: self.id) }
}
