public import Stripe_Calls_1
public import Stripe_Contracts_9
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct Topups: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var topups: Stripe.Path.Topups { .init(contract: contract) }
}

extension Stripe.Path.Topups {
    public func list(
        amount: StripeContracts9.Topups.Request.ListQuery.Amount? = nil,
        created: StripeContracts9.Topups.Request.ListQuery.Created? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil,
        status: StripeContracts9.Topups.Request.ListQuery.Status? = nil
    ) async throws(Stripe.Failure) -> StripeContracts9.Topups.Reply.List {
        try await self.contract.topups.list(
            StripeContracts9.Topups.Request.ListQuery(amount: amount, created: created, endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter, status: status)
        )
    }

    public func create(
        amount: Int64,
        currency: String,
        description: String? = nil,
        expand: [String]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        paymentMethod: String? = nil,
        paymentMethodOptions: StripeContracts9.Topups.Request.Create.PaymentMethodOptions? = nil,
        source: String? = nil,
        statementDescriptor: String? = nil,
        transferGroup: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Topup {
        try await self.contract.topups.create(
            StripeContracts9.Topups.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.Topups.Request.Create(
                amount: amount,
                currency: currency,
                description: description,
                expand: expand,
                metadata: metadata,
                paymentMethod: paymentMethod,
                paymentMethodOptions: paymentMethodOptions,
                source: source,
                statementDescriptor: statementDescriptor,
                transferGroup: transferGroup
            )
        )
    }
}
