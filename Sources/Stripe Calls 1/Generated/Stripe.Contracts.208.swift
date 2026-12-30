public import Coder
public import ISO_4217
public import Stripe_Contracts_9
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.TestHelpers.Issuing {
    public struct Authorizations: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.TestHelpers.Issuing {
    public var authorizations: Stripe.Path.TestHelpers.Issuing.Authorizations { .init(contract: contract) }
}

extension Stripe.Path.TestHelpers.Issuing.Authorizations {
    public func create(
        card: String,
        amount: Int64? = nil,
        amountDetails: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.AmountDetails? = nil,
        authorizationMethod: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.AuthorizationMethod? = nil,
        currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
        expand: [String]? = nil,
        fleet: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fleet? = nil,
        fraudDisputabilityLikelihood: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.FraudDisputabilityLikelihood? = nil,
        fuel: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fuel? = nil,
        isAmountControllable: Bool? = nil,
        merchantAmount: Int64? = nil,
        merchantCurrency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
        merchantData: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.MerchantData? = nil,
        networkData: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.NetworkData? = nil,
        riskAssessment: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.RiskAssessment? = nil,
        verificationData: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData? = nil,
        wallet: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Wallet? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.IssuingAuthorization {
        try await self.contract.testHelpers.issuing.authorizations.create(
            StripeContracts9.TestHelpers.Issuing.Authorizations.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create(
                card: card,
                amount: amount,
                amountDetails: amountDetails,
                authorizationMethod: authorizationMethod,
                currency: currency,
                expand: expand,
                fleet: fleet,
                fraudDisputabilityLikelihood: fraudDisputabilityLikelihood,
                fuel: fuel,
                isAmountControllable: isAmountControllable,
                merchantAmount: merchantAmount,
                merchantCurrency: merchantCurrency,
                merchantData: merchantData,
                networkData: networkData,
                riskAssessment: riskAssessment,
                verificationData: verificationData,
                wallet: wallet
            )
        )
    }
}
