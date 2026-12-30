public import Stripe_Contracts_3
public import Stripe_Types

extension Stripe.Path.CreditNotes.Preview {
    public struct Lines: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.CreditNotes.Preview {
    public var lines: Stripe.Path.CreditNotes.Preview.Lines { .init(contract: contract) }
}

extension Stripe.Path.CreditNotes.Preview.Lines {
    public func list(
        invoice: String,
        amount: Int64? = nil,
        creditAmount: Int64? = nil,
        effectiveAt: Int64? = nil,
        emailType: StripeContracts3.CreditNotes.Preview.Lines.Request.ListQuery.EmailType? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        lines: [StripeContracts3.CreditNotes.Preview.Lines.Request.ListQuery.Lines]? = nil,
        memo: String? = nil,
        metadata: [String: String]? = nil,
        outOfBandAmount: Int64? = nil,
        reason: StripeContracts3.CreditNotes.Preview.Lines.Request.ListQuery.Reason? = nil,
        refundAmount: Int64? = nil,
        refunds: [StripeContracts3.CreditNotes.Preview.Lines.Request.ListQuery.Refunds]? = nil,
        shippingCost: StripeContracts3.CreditNotes.Preview.Lines.Request.ListQuery.ShippingCost? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts3.CreditNotes.Preview.Lines.Reply.List {
        try await self.contract.creditNotes.preview.lines.list(
            StripeContracts3.CreditNotes.Preview.Lines.Request.ListQuery(
                invoice: invoice,
                amount: amount,
                creditAmount: creditAmount,
                effectiveAt: effectiveAt,
                emailType: emailType,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                lines: lines,
                memo: memo,
                metadata: metadata,
                outOfBandAmount: outOfBandAmount,
                reason: reason,
                refundAmount: refundAmount,
                refunds: refunds,
                shippingCost: shippingCost,
                startingAfter: startingAfter
            )
        )
    }
}
