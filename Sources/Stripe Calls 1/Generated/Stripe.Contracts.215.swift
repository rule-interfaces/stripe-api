public import Stripe_Contracts_9
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.TestHelpers.Issuing {
    public struct Authorization: Sendable {
        package let contract: StripeContracts.API
        package let authorization: String
    }
}

extension Stripe.Path.TestHelpers.Issuing {
    public func authorization(_ authorization: String) -> Stripe.Path.TestHelpers.Issuing.Authorization { .init(contract: contract, authorization: authorization) }
}

extension Stripe.Path.TestHelpers.Issuing.Authorization {
    public func capture(
        captureAmount: Int64? = nil,
        closeAuthorization: Bool? = nil,
        expand: [String]? = nil,
        purchaseDetails: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.IssuingAuthorization {
        try await self.contract.testHelpers.issuing.authorizations.capture(
            authorization: self.authorization,
            StripeContracts9.TestHelpers.Issuing.Authorizations.Request.CaptureHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture(captureAmount: captureAmount, closeAuthorization: closeAuthorization, expand: expand, purchaseDetails: purchaseDetails)
        )
    }

    public func expire(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.IssuingAuthorization {
        try await self.contract.testHelpers.issuing.authorizations.expire(
            authorization: self.authorization,
            StripeContracts9.TestHelpers.Issuing.Authorizations.Request.ExpireHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Expire(expand: expand)
        )
    }

    public func finalizeAmount(
        finalAmount: Int64,
        expand: [String]? = nil,
        fleet: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fleet? = nil,
        fuel: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fuel? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.IssuingAuthorization {
        try await self.contract.testHelpers.issuing.authorizations.finalizeAmount(
            authorization: self.authorization,
            StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmountHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount(finalAmount: finalAmount, expand: expand, fleet: fleet, fuel: fuel)
        )
    }

    public func increment(
        incrementAmount: Int64,
        expand: [String]? = nil,
        isAmountControllable: Bool? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.IssuingAuthorization {
        try await self.contract.testHelpers.issuing.authorizations.increment(
            authorization: self.authorization,
            StripeContracts9.TestHelpers.Issuing.Authorizations.Request.IncrementHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Increment(incrementAmount: incrementAmount, expand: expand, isAmountControllable: isAmountControllable)
        )
    }

    public func reverse(expand: [String]? = nil, reverseAmount: Int64? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.IssuingAuthorization {
        try await self.contract.testHelpers.issuing.authorizations.reverse(
            authorization: self.authorization,
            StripeContracts9.TestHelpers.Issuing.Authorizations.Request.ReverseHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Reverse(expand: expand, reverseAmount: reverseAmount)
        )
    }
}
