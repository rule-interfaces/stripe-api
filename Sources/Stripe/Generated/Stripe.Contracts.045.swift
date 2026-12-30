public import Stripe_Calls_1
public import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_3

extension Stripe.Path.V2.Core {
    public struct Accounts: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.Core {
    public var accounts: Stripe.Path.V2.Core.Accounts { .init(contract: contract) }
}

extension Stripe.Path.V2.Core.Accounts {
    public func list(
        appliedConfigurations: [StripeContracts1.V2.Core.Accounts.Request.ListQuery.AppliedConfigurations]? = nil,
        closed: Bool? = nil,
        limit: Int64? = nil,
        page: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts1.V2.Core.Accounts.Reply.List {
        try await self.contract.v2.core.accounts.list(StripeContracts1.V2.Core.Accounts.Request.ListQuery(appliedConfigurations: appliedConfigurations, closed: closed, limit: limit, page: page))
    }

    public func create(
        accountToken: String? = nil,
        configuration: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration? = nil,
        contactEmail: String? = nil,
        contactPhone: String? = nil,
        dashboard: StripeContracts1.V2.Core.Accounts.Request.Create.Dashboard? = nil,
        defaults: StripeContracts1.V2.Core.Accounts.Request.Create.Defaults? = nil,
        displayName: String? = nil,
        identity: StripeContracts1.V2.Core.Accounts.Request.Create.Identity? = nil,
        include: [StripeContracts1.V2.Core.Accounts.Request.Create.Include]? = nil,
        metadata: [String: String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.V2CoreAccount {
        try await self.contract.v2.core.accounts.create(
            StripeContracts1.V2.Core.Accounts.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.Core.Accounts.Request.Create(
                accountToken: accountToken,
                configuration: configuration,
                contactEmail: contactEmail,
                contactPhone: contactPhone,
                dashboard: dashboard,
                defaults: defaults,
                displayName: displayName,
                identity: identity,
                include: include,
                metadata: metadata
            )
        )
    }
}
