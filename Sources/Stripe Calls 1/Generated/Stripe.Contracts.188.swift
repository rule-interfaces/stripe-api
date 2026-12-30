import Stripe_Contracts_8
public import Stripe_Types
public import Stripe_Types_2

extension Stripe.Path.Terminal {
    public struct ConnectionTokens: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Terminal {
    public var connectionTokens: Stripe.Path.Terminal.ConnectionTokens { .init(contract: contract) }
}

extension Stripe.Path.Terminal.ConnectionTokens {
    public func create(expand: [String]? = nil, location: String? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.TerminalConnectionToken {
        try await self.contract.terminal.connectionTokens.create(
            StripeContracts8.Terminal.ConnectionTokens.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Terminal.ConnectionTokens.Request.Create(expand: expand, location: location)
        )
    }
}
