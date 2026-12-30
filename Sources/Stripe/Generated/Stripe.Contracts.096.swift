public import Stripe_Calls_1
import Stripe_Contracts_11
import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.Signals {
    public struct AccountActivity: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.V2.Signals {
    public func accountActivity(_ id: String) -> Stripe.Path.V2.Signals.AccountActivity { .init(contract: contract, id: id) }
}

extension Stripe.Path.V2.Signals.AccountActivity {
    public func get() async throws(Stripe.Failure) -> Stripe.V2SignalsAccountActivity { try await self.contract.v2.signals.accountActivities.get(id: self.id) }

    public func delete(idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.V2DeletedObject {
        try await self.contract.v2.signals.accountActivities.delete(id: self.id, StripeContracts2.V2.Signals.AccountActivities.Request.DeleteHeaders(idempotencyKey: idempotencyKey))
    }
}
