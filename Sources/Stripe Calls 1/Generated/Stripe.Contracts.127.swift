public import Stripe_Contracts_6
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.PaymentRecords {
    public struct ReportPayment: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.PaymentRecords {
    public var reportPayment: Stripe.Path.PaymentRecords.ReportPayment { .init(contract: contract) }
}

extension Stripe.Path.PaymentRecords.ReportPayment {
    public func create(
        amountRequested: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.AmountRequested,
        initiatedAt: Int64,
        paymentMethodDetails: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.PaymentMethodDetails,
        canceled: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.Canceled? = nil,
        customerDetails: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.CustomerDetails? = nil,
        customerPresence: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.CustomerPresence? = nil,
        description: String? = nil,
        expand: [String]? = nil,
        failed: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.Failed? = nil,
        guaranteed: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.Guaranteed? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        outcome: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.Outcome? = nil,
        processorDetails: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.ProcessorDetails? = nil,
        shippingDetails: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.ShippingDetails? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.PaymentRecord {
        try await self.contract.paymentRecords.reportPayment.create(
            StripeContracts6.PaymentRecords.ReportPayment.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.PaymentRecords.ReportPayment.Request.Create(
                amountRequested: amountRequested,
                initiatedAt: initiatedAt,
                paymentMethodDetails: paymentMethodDetails,
                canceled: canceled,
                customerDetails: customerDetails,
                customerPresence: customerPresence,
                description: description,
                expand: expand,
                failed: failed,
                guaranteed: guaranteed,
                metadata: metadata,
                outcome: outcome,
                processorDetails: processorDetails,
                shippingDetails: shippingDetails
            )
        )
    }
}
