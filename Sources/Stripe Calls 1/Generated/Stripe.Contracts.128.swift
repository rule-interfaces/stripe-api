public import Coder
public import ISO_4217
public import Stripe_Contracts_6
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct Payouts: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var payouts: Stripe.Path.Payouts { .init(contract: contract) }
}

extension Stripe.Path.Payouts {
    public func list(
        arrivalDate: StripeContracts6.Payouts.Request.ListQuery.ArrivalDate? = nil,
        created: StripeContracts6.Payouts.Request.ListQuery.Created? = nil,
        destination: String? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil,
        status: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts6.Payouts.Reply.List {
        try await self.contract.payouts.list(
            StripeContracts6.Payouts.Request.ListQuery(
                arrivalDate: arrivalDate,
                created: created,
                destination: destination,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                startingAfter: startingAfter,
                status: status
            )
        )
    }

    public func create(
        amount: Int64,
        currency: Coder::Coder.Text<ISO.`4217`.Code>,
        description: String? = nil,
        destination: String? = nil,
        expand: [String]? = nil,
        metadata: [String: String]? = nil,
        method: StripeContracts6.Payouts.Request.Create.Method? = nil,
        payoutMethod: String? = nil,
        sourceType: StripeContracts6.Payouts.Request.Create.SourceType? = nil,
        statementDescriptor: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Payout {
        try await self.contract.payouts.create(
            StripeContracts6.Payouts.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.Payouts.Request.Create(
                amount: amount,
                currency: currency,
                description: description,
                destination: destination,
                expand: expand,
                metadata: metadata,
                method: method,
                payoutMethod: payoutMethod,
                sourceType: sourceType,
                statementDescriptor: statementDescriptor
            )
        )
    }
}
