public import Stripe_Calls_1
public import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path.AccountStep {
    public struct People: Sendable {
        package let contract: StripeContracts.API
        package let account: String
    }
}

extension Stripe.Path.AccountStep {
    public var people: Stripe.Path.AccountStep.People { .init(contract: contract, account: account) }
}

extension Stripe.Path.AccountStep.People {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        relationship: StripeContracts2.Accounts.People.Request.ListQuery.Relationship? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts2.Accounts.People.Reply.List {
        try await self.contract.accounts.people.list(
            account: self.account,
            StripeContracts2.Accounts.People.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, relationship: relationship, startingAfter: startingAfter)
        )
    }

    public func create(
        additionalTosAcceptances: StripeContracts2.Accounts.People.Request.Create.AdditionalTosAcceptances? = nil,
        address: StripeContracts2.Accounts.People.Request.Create.Address? = nil,
        addressKana: StripeContracts2.Accounts.People.Request.Create.AddressKana? = nil,
        addressKanji: StripeContracts2.Accounts.People.Request.Create.AddressKanji? = nil,
        dob: Stripe.Change<StripeContracts2.Accounts.People.Request.Create.Dob>? = nil,
        documents: StripeContracts2.Accounts.People.Request.Create.Documents? = nil,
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
        politicalExposure: StripeContracts2.Accounts.People.Request.Create.PoliticalExposure? = nil,
        registeredAddress: StripeContracts2.Accounts.People.Request.Create.RegisteredAddress? = nil,
        relationship: StripeContracts2.Accounts.People.Request.Create.Relationship? = nil,
        ssnLast4: String? = nil,
        usCfpbData: StripeContracts2.Accounts.People.Request.Create.UsCfpbData? = nil,
        verification: StripeContracts2.Accounts.People.Request.Create.Verification? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Person {
        try await self.contract.accounts.people.create(
            account: self.account,
            StripeContracts2.Accounts.People.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Accounts.People.Request.Create(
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
}
