public import Stripe_Calls_1
public import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_3

extension Stripe.Path.V2.Core {
    public struct Account: Sendable {
        package let contract: StripeContracts.API
        package let accountId: String
    }
}

extension Stripe.Path.V2.Core {
    public func account(_ accountId: String) -> Stripe.Path.V2.Core.Account { .init(contract: contract, accountId: accountId) }
}

extension Stripe.Path.V2.Core.Account {
    public func get(include: [StripeContracts1.V2.Core.Accounts.Request.GetQuery.Include]? = nil) async throws(Stripe.Failure) -> Stripe.V2CoreAccount {
        try await self.contract.v2.core.accounts.get(accountId: self.accountId, StripeContracts1.V2.Core.Accounts.Request.GetQuery(include: include))
    }

    public func update(
        accountToken: String? = nil,
        configuration: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration? = nil,
        contactEmail: String? = nil,
        contactPhone: String? = nil,
        dashboard: StripeContracts1.V2.Core.Accounts.Request.Update.Dashboard? = nil,
        defaults: StripeContracts1.V2.Core.Accounts.Request.Update.Defaults? = nil,
        displayName: String? = nil,
        identity: StripeContracts1.V2.Core.Accounts.Request.Update.Identity? = nil,
        include: [StripeContracts1.V2.Core.Accounts.Request.Update.Include]? = nil,
        metadata: [String: String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.V2CoreAccount {
        try await self.contract.v2.core.accounts.update(
            accountId: self.accountId,
            StripeContracts1.V2.Core.Accounts.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.Core.Accounts.Request.Update(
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

    public func close(
        appliedConfigurations: [StripeContracts1.V2.Core.Accounts.Request.Close.AppliedConfigurations]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.V2CoreAccount {
        try await self.contract.v2.core.accounts.close(
            accountId: self.accountId,
            StripeContracts1.V2.Core.Accounts.Request.CloseHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.Core.Accounts.Request.Close(appliedConfigurations: appliedConfigurations)
        )
    }

    public func reject(
        reason: StripeContracts1.V2.Core.Accounts.Request.Reject.Reason,
        include: [StripeContracts1.V2.Core.Accounts.Request.Reject.Include]? = nil,
        preserveOperations: [String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.V2CoreAccount {
        try await self.contract.v2.core.accounts.reject(
            accountId: self.accountId,
            StripeContracts1.V2.Core.Accounts.Request.RejectHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.Core.Accounts.Request.Reject(reason: reason, include: include, preserveOperations: preserveOperations)
        )
    }

    public func unreject(include: [StripeContracts1.V2.Core.Accounts.Request.Unreject.Include]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.V2CoreAccount {
        try await self.contract.v2.core.accounts.unreject(
            accountId: self.accountId,
            StripeContracts1.V2.Core.Accounts.Request.UnrejectHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.Core.Accounts.Request.Unreject(include: include)
        )
    }
}
