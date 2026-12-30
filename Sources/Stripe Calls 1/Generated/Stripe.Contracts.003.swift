public import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_1

extension Stripe.Path {
    public struct AccountLinks: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var accountLinks: Stripe.Path.AccountLinks { .init(contract: contract) }
}

extension Stripe.Path.AccountLinks {
    public func create(
        account: String,
        type: StripeContracts2.AccountLinks.Request.Create.TypeValue,
        collect: StripeContracts2.AccountLinks.Request.Create.Collect? = nil,
        collectionOptions: StripeContracts2.AccountLinks.Request.Create.CollectionOptions? = nil,
        expand: [String]? = nil,
        refreshUrl: String? = nil,
        returnUrl: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.AccountLink {
        try await self.contract.accountLinks.create(
            StripeContracts2.AccountLinks.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.AccountLinks.Request.Create(
                account: account,
                type: type,
                collect: collect,
                collectionOptions: collectionOptions,
                expand: expand,
                refreshUrl: refreshUrl,
                returnUrl: returnUrl
            )
        )
    }
}
