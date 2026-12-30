public import Stripe_Calls_1
import Stripe_Contracts_9
public import Stripe_Types

extension Stripe.Path.Treasury {
    public struct ReceivedDebit: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.Treasury {
    public func receivedDebit(_ id: String) -> Stripe.Path.Treasury.ReceivedDebit { .init(contract: contract, id: id) }
}

extension Stripe.Path.Treasury.ReceivedDebit {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.TreasuryReceivedDebit {
        try await self.contract.treasury.receivedDebits.get(id: self.id, StripeContracts9.Treasury.ReceivedDebits.Request.GetQuery(expand: expand))
    }
}
