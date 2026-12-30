public import Stripe_Calls_1
public import Stripe_Contracts_4
public import Stripe_Types
public import Stripe_Types_1

extension Stripe.Path {
    public struct Link: Sendable {
        package let contract: StripeContracts.API
        package let link: String
    }
}

extension Stripe.Path {
    public func link(_ link: String) -> Stripe.Path.Link { .init(contract: contract, link: link) }
}

extension Stripe.Path.Link {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.FileLink {
        try await self.contract.fileLinks.get(link: self.link, StripeContracts4.FileLinks.Request.GetQuery(expand: expand))
    }

    public func update(
        expand: [String]? = nil,
        expiresAt: Stripe.Change<StripeContracts4.FileLinks.Request.Update.ExpiresAt>? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.FileLink {
        try await self.contract.fileLinks.update(
            link: self.link,
            StripeContracts4.FileLinks.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.FileLinks.Request.Update(expand: expand, expiresAt: expiresAt, metadata: metadata)
        )
    }
}
