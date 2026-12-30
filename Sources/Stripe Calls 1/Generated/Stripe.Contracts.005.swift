public import Coder
public import ISO_4217
public import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct Accounts: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var accounts: Stripe.Path.Accounts { .init(contract: contract) }
}

extension Stripe.Path.Accounts {
    public func list(
        created: StripeContracts2.Accounts.Request.ListQuery.Created? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts2.Accounts.Reply.List {
        try await self.contract.accounts.list(StripeContracts2.Accounts.Request.ListQuery(created: created, endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter))
    }

    public func create(
        accountToken: String? = nil,
        bankAccount: StripeContracts2.Accounts.Request.Create.BankAccount? = nil,
        businessProfile: StripeContracts2.Accounts.Request.Create.BusinessProfile? = nil,
        businessType: StripeContracts2.Accounts.Request.Create.BusinessType? = nil,
        capabilities: StripeContracts2.Accounts.Request.Create.Capabilities? = nil,
        company: StripeContracts2.Accounts.Request.Create.Company? = nil,
        controller: StripeContracts2.Accounts.Request.Create.Controller? = nil,
        country: String? = nil,
        defaultCurrency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
        documents: StripeContracts2.Accounts.Request.Create.Documents? = nil,
        email: String? = nil,
        expand: [String]? = nil,
        externalAccount: String? = nil,
        groups: StripeContracts2.Accounts.Request.Create.Groups? = nil,
        individual: StripeContracts2.Accounts.Request.Create.Individual? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        settings: StripeContracts2.Accounts.Request.Create.Settings? = nil,
        tosAcceptance: StripeContracts2.Accounts.Request.Create.TosAcceptance? = nil,
        type: StripeContracts2.Accounts.Request.Create.TypeValue? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Account {
        try await self.contract.accounts.create(
            StripeContracts2.Accounts.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Accounts.Request.Create(
                accountToken: accountToken,
                bankAccount: bankAccount,
                businessProfile: businessProfile,
                businessType: businessType,
                capabilities: capabilities,
                company: company,
                controller: controller,
                country: country,
                defaultCurrency: defaultCurrency,
                documents: documents,
                email: email,
                expand: expand,
                externalAccount: externalAccount,
                groups: groups,
                individual: individual,
                metadata: metadata,
                settings: settings,
                tosAcceptance: tosAcceptance,
                type: type
            )
        )
    }
}
