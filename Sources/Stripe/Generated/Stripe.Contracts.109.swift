public import Stripe_Calls_1
public import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_1
public import Stripe_Types_6

extension Stripe.Path.AccountStep.Persons {
    public struct Item: Sendable {
        package let contract: StripeContracts.API
        package let account: String
        package let person: String
    }
}

extension Stripe.Path.AccountStep.Persons {
    public func callAsFunction(_ person: String) -> Stripe.Path.AccountStep.Persons.Item { .init(contract: contract, account: account, person: person) }
}

extension Stripe.Path.AccountStep.Persons.Item {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.Person {
        try await self.contract.accounts.persons.get(account: self.account, person: self.person, StripeContracts2.Accounts.Persons.Request.GetQuery(expand: expand))
    }

    public func update(
        additionalTosAcceptances: StripeContracts2.Accounts.Persons.Request.Update.AdditionalTosAcceptances? = nil,
        address: StripeContracts2.Accounts.Persons.Request.Update.Address? = nil,
        addressKana: StripeContracts2.Accounts.Persons.Request.Update.AddressKana? = nil,
        addressKanji: StripeContracts2.Accounts.Persons.Request.Update.AddressKanji? = nil,
        dob: Stripe.Change<StripeContracts2.Accounts.Persons.Request.Update.Dob>? = nil,
        documents: StripeContracts2.Accounts.Persons.Request.Update.Documents? = nil,
        email: String? = nil,
        expand: [String]? = nil,
        firstName: String? = nil,
        firstNameKana: String? = nil,
        firstNameKanji: String? = nil,
        fullNameAliases: Stripe.Change<[String]>? = nil,
        gender: String? = nil,
        idNumber: String? = nil,
        idNumberSecondary: String? = nil,
        lastName: String? = nil,
        lastNameKana: String? = nil,
        lastNameKanji: String? = nil,
        maidenName: String? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        nationality: String? = nil,
        personToken: String? = nil,
        phone: String? = nil,
        politicalExposure: StripeContracts2.Accounts.Persons.Request.Update.PoliticalExposure? = nil,
        registeredAddress: StripeContracts2.Accounts.Persons.Request.Update.RegisteredAddress? = nil,
        relationship: StripeContracts2.Accounts.Persons.Request.Update.Relationship? = nil,
        ssnLast4: String? = nil,
        usCfpbData: StripeContracts2.Accounts.Persons.Request.Update.UsCfpbData? = nil,
        verification: StripeContracts2.Accounts.Persons.Request.Update.Verification? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Person {
        try await self.contract.accounts.persons.update(
            account: self.account,
            person: self.person,
            StripeContracts2.Accounts.Persons.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Accounts.Persons.Request.Update(
                additionalTosAcceptances: additionalTosAcceptances,
                address: address,
                addressKana: addressKana,
                addressKanji: addressKanji,
                dob: dob,
                documents: documents,
                email: email,
                expand: expand,
                firstName: firstName,
                firstNameKana: firstNameKana,
                firstNameKanji: firstNameKanji,
                fullNameAliases: fullNameAliases,
                gender: gender,
                idNumber: idNumber,
                idNumberSecondary: idNumberSecondary,
                lastName: lastName,
                lastNameKana: lastNameKana,
                lastNameKanji: lastNameKanji,
                maidenName: maidenName,
                metadata: metadata,
                nationality: nationality,
                personToken: personToken,
                phone: phone,
                politicalExposure: politicalExposure,
                registeredAddress: registeredAddress,
                relationship: relationship,
                ssnLast4: ssnLast4,
                usCfpbData: usCfpbData,
                verification: verification
            )
        )
    }

    public func delete() async throws(Stripe.Failure) -> Stripe.DeletedPerson { try await self.contract.accounts.persons.delete(account: self.account, person: self.person) }
}
