public import Stripe_Contracts_9
public import Stripe_Types

extension Stripe.Path.TestHelpers.Terminal {
    public struct Reader: Sendable {
        package let contract: StripeContracts.API
        package let reader: String
    }
}

extension Stripe.Path.TestHelpers.Terminal {
    public func reader(_ reader: String) -> Stripe.Path.TestHelpers.Terminal.Reader { .init(contract: contract, reader: reader) }
}

extension Stripe.Path.TestHelpers.Terminal.Reader {
    public func presentPaymentMethod(
        amountTip: Int64? = nil,
        card: StripeContracts9.TestHelpers.Terminal.Readers.Request.PresentPaymentMethod.Card? = nil,
        cardPresent: StripeContracts9.TestHelpers.Terminal.Readers.Request.PresentPaymentMethod.CardPresent? = nil,
        expand: [String]? = nil,
        interacPresent: StripeContracts9.TestHelpers.Terminal.Readers.Request.PresentPaymentMethod.InteracPresent? = nil,
        type: StripeContracts9.TestHelpers.Terminal.Readers.Request.PresentPaymentMethod.TypeValue? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts9.TestHelpers.Terminal.Readers.Reply.PresentPaymentMethod {
        try await self.contract.testHelpers.terminal.readers.presentPaymentMethod(
            reader: self.reader,
            StripeContracts9.TestHelpers.Terminal.Readers.Request.PresentPaymentMethodHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Terminal.Readers.Request.PresentPaymentMethod(
                amountTip: amountTip,
                card: card,
                cardPresent: cardPresent,
                expand: expand,
                interacPresent: interacPresent,
                type: type
            )
        )
    }

    public func succeedInputCollection(
        expand: [String]? = nil,
        skipNonRequiredInputs: StripeContracts9.TestHelpers.Terminal.Readers.Request.SucceedInputCollection.SkipNonRequiredInputs? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TerminalReader {
        try await self.contract.testHelpers.terminal.readers.succeedInputCollection(
            reader: self.reader,
            StripeContracts9.TestHelpers.Terminal.Readers.Request.SucceedInputCollectionHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Terminal.Readers.Request.SucceedInputCollection(expand: expand, skipNonRequiredInputs: skipNonRequiredInputs)
        )
    }

    public func timeoutInputCollection(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.TerminalReader {
        try await self.contract.testHelpers.terminal.readers.timeoutInputCollection(
            reader: self.reader,
            StripeContracts9.TestHelpers.Terminal.Readers.Request.TimeoutInputCollectionHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Terminal.Readers.Request.TimeoutInputCollection(expand: expand)
        )
    }
}
