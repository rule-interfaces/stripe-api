public import Stripe_Calls_1
import Stripe_Contracts_9
public import Stripe_Types

extension Stripe.Path.Treasury {
    public struct CreditReversal: Sendable {
        package let contract: StripeContracts.API
        package let creditReversal: String
    }
}

extension Stripe.Path.Treasury {
    public func creditReversal(_ creditReversal: String) -> Stripe.Path.Treasury.CreditReversal { .init(contract: contract, creditReversal: creditReversal) }
}

extension Stripe.Path.Treasury.CreditReversal {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.TreasuryCreditReversal {
        try await self.contract.treasury.creditReversals.get(creditReversal: self.creditReversal, StripeContracts9.Treasury.CreditReversals.Request.GetQuery(expand: expand))
    }
}
