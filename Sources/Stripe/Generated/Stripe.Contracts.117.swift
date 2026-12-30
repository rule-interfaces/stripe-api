public import Stripe_Calls_1
public import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct Charge: Sendable {
        package let contract: StripeContracts.API
        package let charge: String
    }
}

extension Stripe.Path {
    public func charge(_ charge: String) -> Stripe.Path.Charge { .init(contract: contract, charge: charge) }
}

extension Stripe.Path.Charge {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.Charge {
        try await self.contract.charges.get(charge: self.charge, StripeContracts3.Charges.Request.GetQuery(expand: expand))
    }

    public func update(
        customer: String? = nil,
        description: String? = nil,
        expand: [String]? = nil,
        fraudDetails: StripeContracts3.Charges.Request.Update.FraudDetails? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        receiptEmail: String? = nil,
        shipping: StripeContracts3.Charges.Request.Update.Shipping? = nil,
        transferGroup: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Charge {
        try await self.contract.charges.update(
            charge: self.charge,
            StripeContracts3.Charges.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.Charges.Request.Update(
                customer: customer,
                description: description,
                expand: expand,
                fraudDetails: fraudDetails,
                metadata: metadata,
                receiptEmail: receiptEmail,
                shipping: shipping,
                transferGroup: transferGroup
            )
        )
    }

    public func capture(
        amount: Int64? = nil,
        applicationFee: Int64? = nil,
        applicationFeeAmount: Int64? = nil,
        expand: [String]? = nil,
        receiptEmail: String? = nil,
        statementDescriptor: String? = nil,
        statementDescriptorSuffix: String? = nil,
        transferData: StripeContracts3.Charges.Request.Capture.TransferData? = nil,
        transferGroup: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Charge {
        try await self.contract.charges.capture(
            charge: self.charge,
            StripeContracts3.Charges.Request.CaptureHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.Charges.Request.Capture(
                amount: amount,
                applicationFee: applicationFee,
                applicationFeeAmount: applicationFeeAmount,
                expand: expand,
                receiptEmail: receiptEmail,
                statementDescriptor: statementDescriptor,
                statementDescriptorSuffix: statementDescriptorSuffix,
                transferData: transferData,
                transferGroup: transferGroup
            )
        )
    }

    public func refund(
        amount: Int64? = nil,
        expand: [String]? = nil,
        instructionsEmail: String? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        paymentIntent: String? = nil,
        reason: StripeContracts3.Charges.Request.Refund.Reason? = nil,
        refundApplicationFee: Bool? = nil,
        reverseTransfer: Bool? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Charge {
        try await self.contract.charges.refund(
            charge: self.charge,
            StripeContracts3.Charges.Request.RefundHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.Charges.Request.Refund(
                amount: amount,
                expand: expand,
                instructionsEmail: instructionsEmail,
                metadata: metadata,
                paymentIntent: paymentIntent,
                reason: reason,
                refundApplicationFee: refundApplicationFee,
                reverseTransfer: reverseTransfer
            )
        )
    }
}
