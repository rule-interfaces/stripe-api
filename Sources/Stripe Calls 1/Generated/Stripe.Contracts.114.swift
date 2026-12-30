public import Stripe_Contracts_5
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path.Issuing {
    public struct Token: Sendable {
        package let contract: StripeContracts.API
        package let token: String
    }
}

extension Stripe.Path.Issuing {
    public func token(_ token: String) -> Stripe.Path.Issuing.Token { .init(contract: contract, token: token) }
}

extension Stripe.Path.Issuing.Token {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.IssuingToken {
        try await self.contract.issuing.tokens.get(token: self.token, StripeContracts5.Issuing.Tokens.Request.GetQuery(expand: expand))
    }

    public func update(status: StripeContracts5.Issuing.Tokens.Request.Update.Status, expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.IssuingToken {
        try await self.contract.issuing.tokens.update(
            token: self.token,
            StripeContracts5.Issuing.Tokens.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts5.Issuing.Tokens.Request.Update(status: status, expand: expand)
        )
    }
}
