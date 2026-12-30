public import Stripe_Calls_1
public import Stripe_Contracts_6
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct PaymentRecord: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path {
    public func paymentRecord(_ id: String) -> Stripe.Path.PaymentRecord { .init(contract: contract, id: id) }
}

extension Stripe.Path.PaymentRecord {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.PaymentRecord {
        try await self.contract.paymentRecords.get(id: self.id, StripeContracts6.PaymentRecords.Request.GetQuery(expand: expand))
    }

    public func reportPaymentAttempt(
        initiatedAt: Int64,
        canceled: StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.Canceled? = nil,
        description: String? = nil,
        expand: [String]? = nil,
        failed: StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.Failed? = nil,
        guaranteed: StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.Guaranteed? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        outcome: StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.Outcome? = nil,
        paymentMethodDetails: StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.PaymentMethodDetails? = nil,
        shippingDetails: StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.ShippingDetails? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.PaymentRecord {
        try await self.contract.paymentRecords.reportPaymentAttempt(
            id: self.id,
            StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt(
                initiatedAt: initiatedAt,
                canceled: canceled,
                description: description,
                expand: expand,
                failed: failed,
                guaranteed: guaranteed,
                metadata: metadata,
                outcome: outcome,
                paymentMethodDetails: paymentMethodDetails,
                shippingDetails: shippingDetails
            )
        )
    }

    public func reportPaymentAttemptCanceled(
        canceledAt: Int64,
        expand: [String]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.PaymentRecord {
        try await self.contract.paymentRecords.reportPaymentAttemptCanceled(
            id: self.id,
            StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptCanceledHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptCanceled(canceledAt: canceledAt, expand: expand, metadata: metadata)
        )
    }

    public func reportPaymentAttemptFailed(
        failedAt: Int64,
        expand: [String]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.PaymentRecord {
        try await self.contract.paymentRecords.reportPaymentAttemptFailed(
            id: self.id,
            StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptFailedHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptFailed(failedAt: failedAt, expand: expand, metadata: metadata)
        )
    }

    public func reportPaymentAttemptGuaranteed(
        guaranteedAt: Int64,
        expand: [String]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.PaymentRecord {
        try await self.contract.paymentRecords.reportPaymentAttemptGuaranteed(
            id: self.id,
            StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptGuaranteedHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptGuaranteed(guaranteedAt: guaranteedAt, expand: expand, metadata: metadata)
        )
    }

    public func reportPaymentAttemptInformational(
        customerDetails: StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptInformational.CustomerDetails? = nil,
        description: Stripe.Change<String>? = nil,
        expand: [String]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        shippingDetails: Stripe.Change<StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptInformational.ShippingDetails>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.PaymentRecord {
        try await self.contract.paymentRecords.reportPaymentAttemptInformational(
            id: self.id,
            StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptInformationalHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptInformational(
                customerDetails: customerDetails,
                description: description,
                expand: expand,
                metadata: metadata,
                shippingDetails: shippingDetails
            )
        )
    }

    public func reportRefund(
        processorDetails: StripeContracts6.PaymentRecords.Request.ReportRefund.ProcessorDetails,
        amount: StripeContracts6.PaymentRecords.Request.ReportRefund.Amount? = nil,
        expand: [String]? = nil,
        initiatedAt: Int64? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        refunded: StripeContracts6.PaymentRecords.Request.ReportRefund.Refunded? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.PaymentRecord {
        try await self.contract.paymentRecords.reportRefund(
            id: self.id,
            StripeContracts6.PaymentRecords.Request.ReportRefundHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.PaymentRecords.Request.ReportRefund(processorDetails: processorDetails, amount: amount, expand: expand, initiatedAt: initiatedAt, metadata: metadata, refunded: refunded)
        )
    }
}
