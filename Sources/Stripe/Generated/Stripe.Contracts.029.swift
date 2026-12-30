public import Stripe_Calls_1
import Stripe_Contracts_9
public import Stripe_Types

extension Stripe.Path.Treasury {
    public struct ReceivedCredit: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.Treasury {
    public func receivedCredit(_ id: String) -> Stripe.Path.Treasury.ReceivedCredit { .init(contract: contract, id: id) }
}

extension Stripe.Path.Treasury.ReceivedCredit {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.TreasuryReceivedCredit {
        try await self.contract.treasury.receivedCredits.get(id: self.id, StripeContracts9.Treasury.ReceivedCredits.Request.GetQuery(expand: expand))
    }
}
