public import Stripe_Calls_1
public import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.Core.Account {
    public struct PersonTokens: Sendable {
        package let contract: StripeContracts.API
        package let accountId: String
    }
}

extension Stripe.Path.V2.Core.Account {
    public var personTokens: Stripe.Path.V2.Core.Account.PersonTokens { .init(contract: contract, accountId: accountId) }
}

extension Stripe.Path.V2.Core.Account.PersonTokens {
    public func create(
        additionalAddresses: [StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.AdditionalAddresses]? = nil,
        additionalNames: [StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.AdditionalNames]? = nil,
        additionalTermsOfService: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.AdditionalTermsOfService? = nil,
        address: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Address? = nil,
        dateOfBirth: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.DateOfBirth? = nil,
        documents: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents? = nil,
        email: String? = nil,
        givenName: String? = nil,
        idNumbers: [StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.IdNumbers]? = nil,
        legalGender: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.LegalGender? = nil,
        metadata: [String: String]? = nil,
        nationalities: [String]? = nil,
        phone: String? = nil,
        politicalExposure: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.PoliticalExposure? = nil,
        relationship: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Relationship? = nil,
        scriptAddresses: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.ScriptAddresses? = nil,
        scriptNames: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.ScriptNames? = nil,
        surname: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.V2CoreAccountPersonToken {
        try await self.contract.v2.core.accounts.personTokens.create(
            accountId: self.accountId,
            StripeContracts1.V2.Core.Accounts.PersonTokens.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create(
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
