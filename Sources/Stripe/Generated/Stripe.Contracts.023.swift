public import Stripe_Calls_1
import Stripe_Contracts_9
public import Stripe_Types

extension Stripe.Path.Treasury {
    public struct DebitReversal: Sendable {
        package let contract: StripeContracts.API
        package let debitReversal: String
    }
}

extension Stripe.Path.Treasury {
    public func debitReversal(_ debitReversal: String) -> Stripe.Path.Treasury.DebitReversal { .init(contract: contract, debitReversal: debitReversal) }
}

extension Stripe.Path.Treasury.DebitReversal {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.TreasuryDebitReversal {
        try await self.contract.treasury.debitReversals.get(debitReversal: self.debitReversal, StripeContracts9.Treasury.DebitReversals.Request.GetQuery(expand: expand))
    }
}
