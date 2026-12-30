public import Stripe_Contracts_3
public import Stripe_Types

extension Stripe.Path {
    public struct CreditNotes: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var creditNotes: Stripe.Path.CreditNotes { .init(contract: contract) }
}

extension Stripe.Path.CreditNotes {
    public func list(
        created: StripeContracts3.CreditNotes.Request.ListQuery.Created? = nil,
        customer: String? = nil,
        customerAccount: String? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        invoice: String? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts3.CreditNotes.Reply.List {
        try await self.contract.creditNotes.list(
            StripeContracts3.CreditNotes.Request.ListQuery(
                created: created,
                customer: customer,
                customerAccount: customerAccount,
                endingBefore: endingBefore,
                expand: expand,
                invoice: invoice,
                limit: limit,
                startingAfter: startingAfter
            )
        )
    }

    public func create(
        invoice: String,
        amount: Int64? = nil,
        creditAmount: Int64? = nil,
        effectiveAt: Int64? = nil,
        emailType: StripeContracts3.CreditNotes.Request.Create.EmailType? = nil,
        expand: [String]? = nil,
        lines: [StripeContracts3.CreditNotes.Request.Create.Lines]? = nil,
        memo: String? = nil,
        metadata: [String: String]? = nil,
        outOfBandAmount: Int64? = nil,
        reason: StripeContracts3.CreditNotes.Request.Create.Reason? = nil,
        refundAmount: Int64? = nil,
        refunds: [StripeContracts3.CreditNotes.Request.Create.Refunds]? = nil,
        shippingCost: StripeContracts3.CreditNotes.Request.Create.ShippingCost? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.CreditNote {
        try await self.contract.creditNotes.create(
            StripeContracts3.CreditNotes.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.CreditNotes.Request.Create(
                invoice: invoice,
                amount: amount,
                creditAmount: creditAmount,
                effectiveAt: effectiveAt,
                emailType: emailType,
                expand: expand,
                lines: lines,
                memo: memo,
                metadata: metadata,
                outOfBandAmount: outOfBandAmount,
                reason: reason,
                refundAmount: refundAmount,
                refunds: refunds,
                shippingCost: shippingCost
            )
        )
    }
}
