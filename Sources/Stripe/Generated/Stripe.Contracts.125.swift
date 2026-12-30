public import Stripe_Calls_1
import Stripe_Contracts_3
public import Stripe_Types

extension Stripe.Path {
    public struct CreditNote: Sendable {
        package let contract: StripeContracts.API
        package let creditNote: String
    }
}

extension Stripe.Path {
    public func creditNote(_ creditNote: String) -> Stripe.Path.CreditNote { .init(contract: contract, creditNote: creditNote) }
}

extension Stripe.Path.CreditNote {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.CreditNote {
        try await self.contract.creditNotes.get(creditNote: self.creditNote, StripeContracts3.CreditNotes.Request.GetQuery(expand: expand))
    }

    public func update(expand: [String]? = nil, memo: String? = nil, metadata: [String: String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.CreditNote {
        try await self.contract.creditNotes.update(
            creditNote: self.creditNote,
            StripeContracts3.CreditNotes.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.CreditNotes.Request.Update(expand: expand, memo: memo, metadata: metadata)
        )
    }

    public func void(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.CreditNote {
        try await self.contract.creditNotes.void(
            creditNote: self.creditNote,
            StripeContracts3.CreditNotes.Request.VoidHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.CreditNotes.Request.Void(expand: expand)
        )
    }
}
