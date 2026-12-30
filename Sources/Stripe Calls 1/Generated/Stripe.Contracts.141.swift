public import Stripe_Contracts_6
public import Stripe_Types

extension Stripe.Path.Radar {
    public struct PaymentEvaluations: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Radar {
    public var paymentEvaluations: Stripe.Path.Radar.PaymentEvaluations { .init(contract: contract) }
}

extension Stripe.Path.Radar.PaymentEvaluations {
    public func create(
        customerDetails: StripeContracts6.Radar.PaymentEvaluations.Request.Create.CustomerDetails,
        paymentDetails: StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails,
        clientDeviceMetadataDetails: StripeContracts6.Radar.PaymentEvaluations.Request.Create.ClientDeviceMetadataDetails? = nil,
        expand: [String]? = nil,
        metadata: [String: String]? = nil,
        requestedSignals: [StripeContracts6.Radar.PaymentEvaluations.Request.Create.RequestedSignals]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.RadarPaymentEvaluation {
        try await self.contract.radar.paymentEvaluations.create(
            StripeContracts6.Radar.PaymentEvaluations.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.Radar.PaymentEvaluations.Request.Create(
                customerDetails: customerDetails,
                paymentDetails: paymentDetails,
                clientDeviceMetadataDetails: clientDeviceMetadataDetails,
                expand: expand,
                metadata: metadata,
                requestedSignals: requestedSignals
            )
        )
    }
}
