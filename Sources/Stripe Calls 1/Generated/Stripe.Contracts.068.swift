import Stripe_Contracts_4
public import Stripe_Types
public import Stripe_Types_1

extension Stripe.Path {
    public struct EphemeralKeys: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var ephemeralKeys: Stripe.Path.EphemeralKeys { .init(contract: contract) }
}

extension Stripe.Path.EphemeralKeys {
    public func create(
        customer: String? = nil,
        expand: [String]? = nil,
        issuingCard: String? = nil,
        nonce: String? = nil,
        verificationSession: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.EphemeralKey {
        try await self.contract.ephemeralKeys.create(
            StripeContracts4.EphemeralKeys.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.EphemeralKeys.Request.Create(customer: customer, expand: expand, issuingCard: issuingCard, nonce: nonce, verificationSession: verificationSession)
        )
    }
}
