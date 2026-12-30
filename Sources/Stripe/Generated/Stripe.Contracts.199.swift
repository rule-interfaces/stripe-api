public import Stripe_Calls_1
import Stripe_Contracts_9
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct Token: Sendable {
        package let contract: StripeContracts.API
        package let token: String
    }
}

extension Stripe.Path {
    public func token(_ token: String) -> Stripe.Path.Token { .init(contract: contract, token: token) }
}

extension Stripe.Path.Token {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.Token {
        try await self.contract.tokens.get(token: self.token, StripeContracts9.Tokens.Request.GetQuery(expand: expand))
    }
}
