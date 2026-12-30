public import Stripe_Calls_1
public import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.Core.Account {
    public struct Persons: Sendable {
        package let contract: StripeContracts.API
        package let accountId: String
    }
}

extension Stripe.Path.V2.Core.Account {
    public var persons: Stripe.Path.V2.Core.Account.Persons { .init(contract: contract, accountId: accountId) }
}

extension Stripe.Path.V2.Core.Account.Persons {
    public func list(limit: Int64? = nil, page: String? = nil) async throws(Stripe.Failure) -> StripeContracts1.V2.Core.Accounts.Persons.Reply.List {
        try await self.contract.v2.core.accounts.persons.list(accountId: self.accountId, StripeContracts1.V2.Core.Accounts.Persons.Request.ListQuery(limit: limit, page: page))
    }

    public func create(
        additionalAddresses: [StripeContracts1.V2.Core.Accounts.Persons.Request.Create.AdditionalAddresses]? = nil,
        additionalNames: [StripeContracts1.V2.Core.Accounts.Persons.Request.Create.AdditionalNames]? = nil,
        additionalTermsOfService: StripeContracts1.V2.Core.Accounts.Persons.Request.Create.AdditionalTermsOfService? = nil,
        address: StripeContracts1.V2.Core.Accounts.Persons.Request.Create.Address? = nil,
        dateOfBirth: StripeContracts1.V2.Core.Accounts.Persons.Request.Create.DateOfBirth? = nil,
        documents: StripeContracts1.V2.Core.Accounts.Persons.Request.Create.Documents? = nil,
        email: String? = nil,
        givenName: String? = nil,
        idNumbers: [StripeContracts1.V2.Core.Accounts.Persons.Request.Create.IdNumbers]? = nil,
        legalGender: StripeContracts1.V2.Core.Accounts.Persons.Request.Create.LegalGender? = nil,
        metadata: [String: String]? = nil,
        nationalities: [String]? = nil,
        personToken: String? = nil,
        phone: String? = nil,
        politicalExposure: StripeContracts1.V2.Core.Accounts.Persons.Request.Create.PoliticalExposure? = nil,
        relationship: StripeContracts1.V2.Core.Accounts.Persons.Request.Create.Relationship? = nil,
        scriptAddresses: StripeContracts1.V2.Core.Accounts.Persons.Request.Create.ScriptAddresses? = nil,
        scriptNames: StripeContracts1.V2.Core.Accounts.Persons.Request.Create.ScriptNames? = nil,
        surname: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.V2CoreAccountPerson {
        try await self.contract.v2.core.accounts.persons.create(
            accountId: self.accountId,
            StripeContracts1.V2.Core.Accounts.Persons.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.Core.Accounts.Persons.Request.Create(
                additionalAddresses: additionalAddresses,
                additionalNames: additionalNames,
                additionalTermsOfService: additionalTermsOfService,
                address: address,
                dateOfBirth: dateOfBirth,
                documents: documents,
                email: email,
                givenName: givenName,
                idNumbers: idNumbers,
                legalGender: legalGender,
                metadata: metadata,
                nationalities: nationalities,
                personToken: personToken,
                phone: phone,
                politicalExposure: politicalExposure,
                relationship: relationship,
                scriptAddresses: scriptAddresses,
                scriptNames: scriptNames,
                surname: surname
            )
        )
    }
}
