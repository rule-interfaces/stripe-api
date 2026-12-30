public import Stripe_Calls_1
public import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.Core.Account {
    public struct Person: Sendable {
        package let contract: StripeContracts.API
        package let accountId: String
        package let id: String
    }
}

extension Stripe.Path.V2.Core.Account {
    public func person(_ id: String) -> Stripe.Path.V2.Core.Account.Person { .init(contract: contract, accountId: accountId, id: id) }
}

extension Stripe.Path.V2.Core.Account.Person {
    public func get() async throws(Stripe.Failure) -> Stripe.V2CoreAccountPerson { try await self.contract.v2.core.accounts.persons.get(accountId: self.accountId, id: self.id) }

    public func update(
        additionalAddresses: [StripeContracts1.V2.Core.Accounts.Persons.Request.Update.AdditionalAddresses]? = nil,
        additionalNames: [StripeContracts1.V2.Core.Accounts.Persons.Request.Update.AdditionalNames]? = nil,
        additionalTermsOfService: StripeContracts1.V2.Core.Accounts.Persons.Request.Update.AdditionalTermsOfService? = nil,
        address: StripeContracts1.V2.Core.Accounts.Persons.Request.Update.Address? = nil,
        dateOfBirth: StripeContracts1.V2.Core.Accounts.Persons.Request.Update.DateOfBirth? = nil,
        documents: StripeContracts1.V2.Core.Accounts.Persons.Request.Update.Documents? = nil,
        email: String? = nil,
        givenName: String? = nil,
        idNumbers: [StripeContracts1.V2.Core.Accounts.Persons.Request.Update.IdNumbers]? = nil,
        legalGender: StripeContracts1.V2.Core.Accounts.Persons.Request.Update.LegalGender? = nil,
        metadata: [String: String]? = nil,
        nationalities: [String]? = nil,
        personToken: String? = nil,
        phone: String? = nil,
        politicalExposure: StripeContracts1.V2.Core.Accounts.Persons.Request.Update.PoliticalExposure? = nil,
        relationship: StripeContracts1.V2.Core.Accounts.Persons.Request.Update.Relationship? = nil,
        scriptAddresses: StripeContracts1.V2.Core.Accounts.Persons.Request.Update.ScriptAddresses? = nil,
        scriptNames: StripeContracts1.V2.Core.Accounts.Persons.Request.Update.ScriptNames? = nil,
        surname: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.V2CoreAccountPerson {
        try await self.contract.v2.core.accounts.persons.update(
            accountId: self.accountId,
            id: self.id,
            StripeContracts1.V2.Core.Accounts.Persons.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.Core.Accounts.Persons.Request.Update(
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

    public func delete(idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.V2DeletedObject {
        try await self.contract.v2.core.accounts.persons.delete(accountId: self.accountId, id: self.id, StripeContracts1.V2.Core.Accounts.Persons.Request.DeleteHeaders(idempotencyKey: idempotencyKey))
    }
}
