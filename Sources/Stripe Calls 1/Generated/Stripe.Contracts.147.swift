public import Coder
public import ISO_4217
public import Stripe_Contracts_7
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct Refunds: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var refunds: Stripe.Path.Refunds { .init(contract: contract) }
}

extension Stripe.Path.Refunds {
    public func list(
        charge: String? = nil,
        created: StripeContracts7.Refunds.Request.ListQuery.Created? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        paymentIntent: String? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts7.Refunds.Reply.List {
        try await self.contract.refunds.list(
            StripeContracts7.Refunds.Request.ListQuery(
                charge: charge,
                created: created,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                paymentIntent: paymentIntent,
                startingAfter: startingAfter
            )
        )
    }

    public func create(
        amount: Int64? = nil,
        charge: String? = nil,
        currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
        customer: String? = nil,
        expand: [String]? = nil,
        instructionsEmail: String? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        origin: String? = nil,
        paymentIntent: String? = nil,
        reason: StripeContracts7.Refunds.Request.Create.Reason? = nil,
        refundApplicationFee: Bool? = nil,
        reverseTransfer: Bool? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Refund {
        try await self.contract.refunds.create(
            StripeContracts7.Refunds.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts7.Refunds.Request.Create(
                amount: amount,
                charge: charge,
                currency: currency,
                customer: customer,
                expand: expand,
                instructionsEmail: instructionsEmail,
                metadata: metadata,
                origin: origin,
                paymentIntent: paymentIntent,
                reason: reason,
                refundApplicationFee: refundApplicationFee,
                reverseTransfer: reverseTransfer
            )
        )
    }
}
