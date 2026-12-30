public import Stripe_Contracts_8
public import Stripe_Types
public import Stripe_Types_1

extension Stripe.Path.Terminal {
    public struct Reader: Sendable {
        package let contract: StripeContracts.API
        package let reader: String
    }
}

extension Stripe.Path.Terminal {
    public func reader(_ reader: String) -> Stripe.Path.Terminal.Reader { .init(contract: contract, reader: reader) }
}

extension Stripe.Path.Terminal.Reader {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Readers.Reply.Get {
        try await self.contract.terminal.readers.get(reader: self.reader, StripeContracts8.Terminal.Readers.Request.GetQuery(expand: expand))
    }

    public func update(
        expand: [String]? = nil,
        label: Stripe.Change<String>? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Readers.Reply.Update {
        try await self.contract.terminal.readers.update(
            reader: self.reader,
            StripeContracts8.Terminal.Readers.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Terminal.Readers.Request.Update(expand: expand, label: label, metadata: metadata)
        )
    }

    public func delete() async throws(Stripe.Failure) -> Stripe.DeletedTerminalReader { try await self.contract.terminal.readers.delete(reader: self.reader) }

    public func cancelAction(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Readers.Reply.CancelAction {
        try await self.contract.terminal.readers.cancelAction(
            reader: self.reader,
            StripeContracts8.Terminal.Readers.Request.CancelActionHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Terminal.Readers.Request.CancelAction(expand: expand)
        )
    }

    public func collectInputs(
        inputs: [StripeContracts8.Terminal.Readers.Request.CollectInputs.Inputs],
        expand: [String]? = nil,
        metadata: [String: String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Readers.Reply.CollectInputs {
        try await self.contract.terminal.readers.collectInputs(
            reader: self.reader,
            StripeContracts8.Terminal.Readers.Request.CollectInputsHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Terminal.Readers.Request.CollectInputs(inputs: inputs, expand: expand, metadata: metadata)
        )
    }

    public func collectPaymentMethod(
        paymentIntent: String,
        collectConfig: StripeContracts8.Terminal.Readers.Request.CollectPaymentMethod.CollectConfig? = nil,
        expand: [String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Readers.Reply.CollectPaymentMethod {
        try await self.contract.terminal.readers.collectPaymentMethod(
            reader: self.reader,
            StripeContracts8.Terminal.Readers.Request.CollectPaymentMethodHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Terminal.Readers.Request.CollectPaymentMethod(paymentIntent: paymentIntent, collectConfig: collectConfig, expand: expand)
        )
    }

    public func confirmPaymentIntent(
        paymentIntent: String,
        confirmConfig: StripeContracts8.Terminal.Readers.Request.ConfirmPaymentIntent.ConfirmConfig? = nil,
        expand: [String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Readers.Reply.ConfirmPaymentIntent {
        try await self.contract.terminal.readers.confirmPaymentIntent(
            reader: self.reader,
            StripeContracts8.Terminal.Readers.Request.ConfirmPaymentIntentHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Terminal.Readers.Request.ConfirmPaymentIntent(paymentIntent: paymentIntent, confirmConfig: confirmConfig, expand: expand)
        )
    }

    public func processPaymentIntent(
        paymentIntent: String,
        expand: [String]? = nil,
        processConfig: StripeContracts8.Terminal.Readers.Request.ProcessPaymentIntent.ProcessConfig? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Readers.Reply.ProcessPaymentIntent {
        try await self.contract.terminal.readers.processPaymentIntent(
            reader: self.reader,
            StripeContracts8.Terminal.Readers.Request.ProcessPaymentIntentHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Terminal.Readers.Request.ProcessPaymentIntent(paymentIntent: paymentIntent, expand: expand, processConfig: processConfig)
        )
    }

    public func processSetupIntent(
        allowRedisplay: StripeContracts8.Terminal.Readers.Request.ProcessSetupIntent.AllowRedisplay,
        setupIntent: String,
        expand: [String]? = nil,
        processConfig: StripeContracts8.Terminal.Readers.Request.ProcessSetupIntent.ProcessConfig? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Readers.Reply.ProcessSetupIntent {
        try await self.contract.terminal.readers.processSetupIntent(
            reader: self.reader,
            StripeContracts8.Terminal.Readers.Request.ProcessSetupIntentHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Terminal.Readers.Request.ProcessSetupIntent(allowRedisplay: allowRedisplay, setupIntent: setupIntent, expand: expand, processConfig: processConfig)
        )
    }

    public func refundPayment(
        amount: Int64? = nil,
        charge: String? = nil,
        expand: [String]? = nil,
        metadata: [String: String]? = nil,
        paymentIntent: String? = nil,
        refundApplicationFee: Bool? = nil,
        refundPaymentConfig: StripeContracts8.Terminal.Readers.Request.RefundPayment.RefundPaymentConfig? = nil,
        reverseTransfer: Bool? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Readers.Reply.RefundPayment {
        try await self.contract.terminal.readers.refundPayment(
            reader: self.reader,
            StripeContracts8.Terminal.Readers.Request.RefundPaymentHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Terminal.Readers.Request.RefundPayment(
                amount: amount,
                charge: charge,
                expand: expand,
                metadata: metadata,
                paymentIntent: paymentIntent,
                refundApplicationFee: refundApplicationFee,
                refundPaymentConfig: refundPaymentConfig,
                reverseTransfer: reverseTransfer
            )
        )
    }

    public func setReaderDisplay(
        cart: StripeContracts8.Terminal.Readers.Request.SetReaderDisplay.Cart? = nil,
        expand: [String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Readers.Reply.SetReaderDisplay {
        try await self.contract.terminal.readers.setReaderDisplay(
            reader: self.reader,
            StripeContracts8.Terminal.Readers.Request.SetReaderDisplayHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Terminal.Readers.Request.SetReaderDisplay(cart: cart, expand: expand)
        )
    }
}
