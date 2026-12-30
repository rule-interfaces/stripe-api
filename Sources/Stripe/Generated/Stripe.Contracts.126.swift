public import Stripe_Calls_1
public import Stripe_Contracts_3
public import Stripe_Types

extension Stripe.Path.CreditNote {
    public struct Lines: Sendable {
        package let contract: StripeContracts.API
        package let creditNote: String
    }
}

extension Stripe.Path.CreditNote {
    public var lines: Stripe.Path.CreditNote.Lines { .init(contract: contract, creditNote: creditNote) }
}

extension Stripe.Path.CreditNote.Lines {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts3.CreditNotes.Lines.Reply.List {
        try await self.contract.creditNotes.lines.list(
            creditNote: self.creditNote,
            StripeContracts3.CreditNotes.Lines.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }
}
