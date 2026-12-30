public import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_1

extension Stripe.Path.ApplePay {
    public struct Domains: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.ApplePay {
    public var domains: Stripe.Path.ApplePay.Domains { .init(contract: contract) }
}

extension Stripe.Path.ApplePay.Domains {
    public func list(
        domainName: String? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts2.ApplePay.Domains.Reply.List {
        try await self.contract.applePay.domains.list(
            StripeContracts2.ApplePay.Domains.Request.ListQuery(domainName: domainName, endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }

    public func create(domainName: String, expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.ApplePayDomain {
        try await self.contract.applePay.domains.create(
            StripeContracts2.ApplePay.Domains.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.ApplePay.Domains.Request.Create(domainName: domainName, expand: expand)
        )
    }
}
