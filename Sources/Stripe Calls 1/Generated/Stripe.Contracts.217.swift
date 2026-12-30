import Stripe_Contracts_9
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.TestHelpers.Issuing.Authorization.FraudChallenges {
    public struct Respond: Sendable {
        package let contract: StripeContracts.API
        package let authorization: String
    }
}

extension Stripe.Path.TestHelpers.Issuing.Authorization.FraudChallenges {
    public var respond: Stripe.Path.TestHelpers.Issuing.Authorization.FraudChallenges.Respond { .init(contract: contract, authorization: authorization) }
}

extension Stripe.Path.TestHelpers.Issuing.Authorization.FraudChallenges.Respond {
    public func create(confirmed: Bool, expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.IssuingAuthorization {
        try await self.contract.testHelpers.issuing.authorizations.fraudChallenges.respond.create(
            authorization: self.authorization,
            StripeContracts9.TestHelpers.Issuing.Authorizations.FraudChallenges.Respond.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Issuing.Authorizations.FraudChallenges.Respond.Request.Create(confirmed: confirmed, expand: expand)
        )
    }
}
