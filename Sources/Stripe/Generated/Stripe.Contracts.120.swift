public import Coder
public import ISO_4217
public import Stripe_Calls_1
public import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.Charge {
    public struct Refunds: Sendable {
        package let contract: StripeContracts.API
        package let charge: String
    }
}

extension Stripe.Path.Charge {
    public var refunds: Stripe.Path.Charge.Refunds { .init(contract: contract, charge: charge) }
}

extension Stripe.Path.Charge.Refunds {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts3.Charges.Refunds.Reply.List {
        try await self.contract.charges.refunds.list(
            charge: self.charge,
            StripeContracts3.Charges.Refunds.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }

    public func create(
        amount: Int64? = nil,
        currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
        customer: String? = nil,
        expand: [String]? = nil,
        instructionsEmail: String? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        origin: String? = nil,
        paymentIntent: String? = nil,
        reason: StripeContracts3.Charges.Refunds.Request.Create.Reason? = nil,
        refundApplicationFee: Bool? = nil,
        reverseTransfer: Bool? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Refund {
        try await self.contract.charges.refunds.create(
            charge: self.charge,
            StripeContracts3.Charges.Refunds.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.Charges.Refunds.Request.Create(
                amount: amount,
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
