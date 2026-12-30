public import Coder
public import ISO_4217
public import Stripe_Calls_1
public import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_1
public import Stripe_Types_7

extension Stripe.Path {
    public struct AccountStep: Sendable {
        package let contract: StripeContracts.API
        package let account: String
    }
}

extension Stripe.Path {
    public func account(_ account: String) -> Stripe.Path.AccountStep { .init(contract: contract, account: account) }
}

extension Stripe.Path.AccountStep {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.Account {
        try await self.contract.accounts.get(account: self.account, StripeContracts2.Accounts.Request.GetQuery(expand: expand))
    }

    public func update(
        accountToken: String? = nil,
        businessProfile: StripeContracts2.Accounts.Request.Update.BusinessProfile? = nil,
        businessType: StripeContracts2.Accounts.Request.Update.BusinessType? = nil,
        capabilities: StripeContracts2.Accounts.Request.Update.Capabilities? = nil,
        company: StripeContracts2.Accounts.Request.Update.Company? = nil,
        defaultCurrency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
        documents: StripeContracts2.Accounts.Request.Update.Documents? = nil,
        email: String? = nil,
        expand: [String]? = nil,
        externalAccount: String? = nil,
        groups: StripeContracts2.Accounts.Request.Update.Groups? = nil,
        individual: StripeContracts2.Accounts.Request.Update.Individual? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        settings: StripeContracts2.Accounts.Request.Update.Settings? = nil,
        tosAcceptance: StripeContracts2.Accounts.Request.Update.TosAcceptance? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Account {
        try await self.contract.accounts.update(
            account: self.account,
            StripeContracts2.Accounts.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Accounts.Request.Update(
                accountToken: accountToken,
                businessProfile: businessProfile,
                businessType: businessType,
                capabilities: capabilities,
                company: company,
                defaultCurrency: defaultCurrency,
                documents: documents,
                email: email,
                expand: expand,
                externalAccount: externalAccount,
                groups: groups,
                individual: individual,
                metadata: metadata,
                settings: settings,
                tosAcceptance: tosAcceptance
            )
        )
    }

    public func delete() async throws(Stripe.Failure) -> Stripe.DeletedAccount { try await self.contract.accounts.delete(account: self.account) }

    public func loginLinks(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.LoginLink {
        try await self.contract.accounts.loginLinks(
            account: self.account,
            StripeContracts2.Accounts.Request.LoginLinksHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Accounts.Request.LoginLinks(expand: expand)
        )
    }

    public func reject(
        reason: StripeContracts2.Accounts.Request.Reject.Reason,
        expand: [String]? = nil,
        payoutsAction: StripeContracts2.Accounts.Request.Reject.PayoutsAction? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Account {
        try await self.contract.accounts.reject(
            account: self.account,
            StripeContracts2.Accounts.Request.RejectHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Accounts.Request.Reject(reason: reason, expand: expand, payoutsAction: payoutsAction)
        )
    }

    public func unreject(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.Account {
        try await self.contract.accounts.unreject(
            account: self.account,
            StripeContracts2.Accounts.Request.UnrejectHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Accounts.Request.Unreject(expand: expand)
        )
    }
}
