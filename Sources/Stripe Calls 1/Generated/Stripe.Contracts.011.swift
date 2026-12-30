public import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.Apps {
    public struct Installs: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Apps {
    public var installs: Stripe.Path.Apps.Installs { .init(contract: contract) }
}

extension Stripe.Path.Apps.Installs {
    public func list(
        account: String? = nil,
        app: String? = nil,
        approvalRequired: Bool? = nil,
        channel: StripeContracts2.Apps.Installs.Request.ListQuery.Channel? = nil,
        created: StripeContracts2.Apps.Installs.Request.ListQuery.Created? = nil,
        createdBy: String? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil,
        status: StripeContracts2.Apps.Installs.Request.ListQuery.Status? = nil
    ) async throws(Stripe.Failure) -> StripeContracts2.Apps.Installs.Reply.List {
        try await self.contract.apps.installs.list(
            StripeContracts2.Apps.Installs.Request.ListQuery(
                account: account,
                app: app,
                approvalRequired: approvalRequired,
                channel: channel,
                created: created,
                createdBy: createdBy,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                startingAfter: startingAfter,
                status: status
            )
        )
    }

    public func create(
        app: String,
        channel: StripeContracts2.Apps.Installs.Request.Create.Channel? = nil,
        codeChallenge: String? = nil,
        codeChallengeMethod: String? = nil,
        expand: [String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.AppsInstall {
        try await self.contract.apps.installs.create(
            StripeContracts2.Apps.Installs.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Apps.Installs.Request.Create(app: app, channel: channel, codeChallenge: codeChallenge, codeChallengeMethod: codeChallengeMethod, expand: expand)
        )
    }
}
