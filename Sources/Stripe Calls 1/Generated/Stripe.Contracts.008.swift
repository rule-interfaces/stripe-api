import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_1

extension Stripe.Path.ApplePay {
    public struct Domain: Sendable {
        package let contract: StripeContracts.API
        package let domain: String
    }
}

extension Stripe.Path.ApplePay {
    public func domain(_ domain: String) -> Stripe.Path.ApplePay.Domain { .init(contract: contract, domain: domain) }
}

extension Stripe.Path.ApplePay.Domain {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.ApplePayDomain {
        try await self.contract.applePay.domains.get(domain: self.domain, StripeContracts2.ApplePay.Domains.Request.GetQuery(expand: expand))
    }

    public func delete() async throws(Stripe.Failure) -> Stripe.DeletedApplePayDomain { try await self.contract.applePay.domains.delete(domain: self.domain) }
}
