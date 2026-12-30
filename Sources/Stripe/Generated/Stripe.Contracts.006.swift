public import Coder
public import ISO_4217
public import Stripe_Calls_1
public import Stripe_Contracts_9
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.ThreeDSecure {
    public struct Authentications: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.ThreeDSecure {
    public var authentications: Stripe.Path.ThreeDSecure.Authentications { .init(contract: contract) }
}

extension Stripe.Path.ThreeDSecure.Authentications {
    public func list(
        created: StripeContracts9.ThreeDSecure.Authentications.Request.ListQuery.Created? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil,
        status: StripeContracts9.ThreeDSecure.Authentications.Request.ListQuery.Status? = nil
    ) async throws(Stripe.Failure) -> StripeContracts9.ThreeDSecure.Authentications.Reply.List {
        try await self.contract.threeDSecure.authentications.list(
            StripeContracts9.ThreeDSecure.Authentications.Request.ListQuery(created: created, endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter, status: status)
        )
    }

    public func create(
        channel: StripeContracts9.ThreeDSecure.Authentications.Request.Create.Channel,
        messageCategory: StripeContracts9.ThreeDSecure.Authentications.Request.Create.MessageCategory,
        acquirerDetails: StripeContracts9.ThreeDSecure.Authentications.Request.Create.AcquirerDetails? = nil,
        amount: Int64? = nil,
        currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
        directoryServer: StripeContracts9.ThreeDSecure.Authentications.Request.Create.DirectoryServer? = nil,
        expand: [String]? = nil,
        flowPreference: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FlowPreference? = nil,
        futureUsage: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FutureUsage? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        paymentMethod: String? = nil,
        paymentMethodData: StripeContracts9.ThreeDSecure.Authentications.Request.Create.PaymentMethodData? = nil,
        reason: StripeContracts9.ThreeDSecure.Authentications.Request.Create.Reason? = nil,
        shippingAddress: StripeContracts9.ThreeDSecure.Authentications.Request.Create.ShippingAddress? = nil,
        submit: StripeContracts9.ThreeDSecure.Authentications.Request.Create.Submit? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.ThreeDSecureAuthentication {
        try await self.contract.threeDSecure.authentications.create(
            StripeContracts9.ThreeDSecure.Authentications.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.ThreeDSecure.Authentications.Request.Create(
                channel: channel,
                messageCategory: messageCategory,
                acquirerDetails: acquirerDetails,
                amount: amount,
                currency: currency,
                directoryServer: directoryServer,
                expand: expand,
                flowPreference: flowPreference,
                futureUsage: futureUsage,
                metadata: metadata,
                paymentMethod: paymentMethod,
                paymentMethodData: paymentMethodData,
                reason: reason,
                shippingAddress: shippingAddress,
                submit: submit
            )
        )
    }
}
