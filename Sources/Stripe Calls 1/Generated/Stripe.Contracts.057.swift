public import Stripe_Contracts_3
public import Stripe_Types

extension Stripe.Path.CreditNotes {
    public struct Preview: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.CreditNotes {
    public var preview: Stripe.Path.CreditNotes.Preview { .init(contract: contract) }
}

extension Stripe.Path.CreditNotes.Preview {
    public func get(
        invoice: String,
        amount: Int64? = nil,
        creditAmount: Int64? = nil,
        effectiveAt: Int64? = nil,
        emailType: StripeContracts3.CreditNotes.Preview.Request.GetQuery.EmailType? = nil,
        expand: [String]? = nil,
        lines: [StripeContracts3.CreditNotes.Preview.Request.GetQuery.Lines]? = nil,
        memo: String? = nil,
        metadata: [String: String]? = nil,
        outOfBandAmount: Int64? = nil,
        reason: StripeContracts3.CreditNotes.Preview.Request.GetQuery.Reason? = nil,
        refundAmount: Int64? = nil,
        refunds: [StripeContracts3.CreditNotes.Preview.Request.GetQuery.Refunds]? = nil,
        shippingCost: StripeContracts3.CreditNotes.Preview.Request.GetQuery.ShippingCost? = nil
    ) async throws(Stripe.Failure) -> Stripe.CreditNote {
        try await self.contract.creditNotes.preview.get(
            StripeContracts3.CreditNotes.Preview.Request.GetQuery(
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
