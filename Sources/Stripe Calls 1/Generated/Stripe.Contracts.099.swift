public import Stripe_Contracts_5
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path.Issuing {
    public struct Cardholders: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Issuing {
    public var cardholders: Stripe.Path.Issuing.Cardholders { .init(contract: contract) }
}

extension Stripe.Path.Issuing.Cardholders {
    public func list(
        created: StripeContracts5.Issuing.Cardholders.Request.ListQuery.Created? = nil,
        email: String? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        phoneNumber: String? = nil,
        startingAfter: String? = nil,
        status: StripeContracts5.Issuing.Cardholders.Request.ListQuery.Status? = nil,
        type: StripeContracts5.Issuing.Cardholders.Request.ListQuery.TypeValue? = nil
    ) async throws(Stripe.Failure) -> StripeContracts5.Issuing.Cardholders.Reply.List {
        try await self.contract.issuing.cardholders.list(
            StripeContracts5.Issuing.Cardholders.Request.ListQuery(
                created: created,
                email: email,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                phoneNumber: phoneNumber,
                startingAfter: startingAfter,
                status: status,
                type: type
            )
        )
    }

    public func create(
        billing: StripeContracts5.Issuing.Cardholders.Request.Create.Billing,
        name: String,
        company: StripeContracts5.Issuing.Cardholders.Request.Create.Company? = nil,
        email: String? = nil,
        expand: [String]? = nil,
        individual: StripeContracts5.Issuing.Cardholders.Request.Create.Individual? = nil,
        metadata: [String: String]? = nil,
        phoneNumber: String? = nil,
        preferredLocales: [StripeContracts5.Issuing.Cardholders.Request.Create.PreferredLocales]? = nil,
        spendingControls: StripeContracts5.Issuing.Cardholders.Request.Create.SpendingControls? = nil,
        status: StripeContracts5.Issuing.Cardholders.Request.Create.Status? = nil,
        type: StripeContracts5.Issuing.Cardholders.Request.Create.TypeValue? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.IssuingCardholder {
        try await self.contract.issuing.cardholders.create(
            StripeContracts5.Issuing.Cardholders.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts5.Issuing.Cardholders.Request.Create(
                billing: billing,
                name: name,
                company: company,
                email: email,
                expand: expand,
                individual: individual,
                metadata: metadata,
                phoneNumber: phoneNumber,
                preferredLocales: preferredLocales,
                spendingControls: spendingControls,
                status: status,
                type: type
            )
        )
    }
}
