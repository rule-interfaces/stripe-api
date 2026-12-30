public import Stripe_Types

extension Stripe.Path.TestHelpers.Issuing.Authorization {
    public struct FraudChallenges: Sendable {
        package let contract: StripeContracts.API
        package let authorization: String
    }
}

extension Stripe.Path.TestHelpers.Issuing.Authorization {
    public var fraudChallenges: Stripe.Path.TestHelpers.Issuing.Authorization.FraudChallenges { .init(contract: contract, authorization: authorization) }
}
