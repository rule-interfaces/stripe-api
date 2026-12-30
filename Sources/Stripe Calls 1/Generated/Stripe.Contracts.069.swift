import Stripe_Contracts_4
public import Stripe_Types
public import Stripe_Types_1

extension Stripe.Path.EphemeralKeys {
    public struct Item: Sendable {
        package let contract: StripeContracts.API
        package let key: String
    }
}

extension Stripe.Path.EphemeralKeys {
    public func callAsFunction(_ key: String) -> Stripe.Path.EphemeralKeys.Item { .init(contract: contract, key: key) }
}

extension Stripe.Path.EphemeralKeys.Item {
    public func delete(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.EphemeralKey {
        try await self.contract.ephemeralKeys.delete(key: self.key, StripeContracts4.EphemeralKeys.Request.Delete(expand: expand))
    }
}
