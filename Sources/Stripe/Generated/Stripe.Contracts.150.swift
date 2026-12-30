public import Stripe_Calls_1
public import Stripe_Contracts_4
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct ExternalAccount: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path {
    public func externalAccount(_ id: String) -> Stripe.Path.ExternalAccount { .init(contract: contract, id: id) }
}

extension Stripe.Path.ExternalAccount {
    public func update(
        accountHolderName: String? = nil,
        accountHolderType: Stripe.Change<StripeContracts4.ExternalAccounts.Request.Update.AccountHolderType>? = nil,
        accountType: StripeContracts4.ExternalAccounts.Request.Update.AccountType? = nil,
        addressCity: String? = nil,
        addressCountry: String? = nil,
        addressLine1: String? = nil,
        addressLine2: String? = nil,
        addressState: String? = nil,
        addressZip: String? = nil,
        defaultForCurrency: Bool? = nil,
        documents: StripeContracts4.ExternalAccounts.Request.Update.Documents? = nil,
        expMonth: String? = nil,
        expYear: String? = nil,
        expand: [String]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        name: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.ExternalAccount {
        try await self.contract.externalAccounts.update(
            id: self.id,
            StripeContracts4.ExternalAccounts.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.ExternalAccounts.Request.Update(
                accountHolderName: accountHolderName,
                accountHolderType: accountHolderType,
                accountType: accountType,
                addressCity: addressCity,
                addressCountry: addressCountry,
                addressLine1: addressLine1,
                addressLine2: addressLine2,
                addressState: addressState,
                addressZip: addressZip,
                defaultForCurrency: defaultForCurrency,
                documents: documents,
                expMonth: expMonth,
                expYear: expYear,
                expand: expand,
                metadata: metadata,
                name: name
            )
        )
    }
}
