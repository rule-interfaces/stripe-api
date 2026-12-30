public import Stripe_Calls_1
import Stripe_Contracts_3
public import Stripe_Types

extension Stripe.Path {
    public struct ConfirmationToken: Sendable {
        package let contract: StripeContracts.API
        package let confirmationToken: String
    }
}

extension Stripe.Path {
    public func confirmationToken(_ confirmationToken: String) -> Stripe.Path.ConfirmationToken { .init(contract: contract, confirmationToken: confirmationToken) }
}

extension Stripe.Path.ConfirmationToken {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.ConfirmationToken {
        try await self.contract.confirmationTokens.get(confirmationToken: self.confirmationToken, StripeContracts3.ConfirmationTokens.Request.GetQuery(expand: expand))
    }
}
