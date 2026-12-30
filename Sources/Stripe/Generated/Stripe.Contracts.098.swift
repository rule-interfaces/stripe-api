public import Stripe_Calls_1
import Stripe_Contracts_11
import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.Signals {
    public struct AccountSignal: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.V2.Signals {
    public func accountSignal(_ id: String) -> Stripe.Path.V2.Signals.AccountSignal { .init(contract: contract, id: id) }
}

extension Stripe.Path.V2.Signals.AccountSignal {
    public func get() async throws(Stripe.Failure) -> Stripe.V2SignalsAccountSignal { try await self.contract.v2.signals.accountSignals.get(id: self.id) }
}
