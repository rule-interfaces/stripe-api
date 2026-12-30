public import Coder
public import ISO_4217
public import Stripe_Contracts_7
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path {
    public struct Sources: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var sources: Stripe.Path.Sources { .init(contract: contract) }
}

extension Stripe.Path.Sources {
    public func create(
        amount: Int64? = nil,
        currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
        customer: String? = nil,
        expand: [String]? = nil,
        flow: StripeContracts7.Sources.Request.Create.Flow? = nil,
        mandate: StripeContracts7.Sources.Request.Create.Mandate? = nil,
        metadata: [String: String]? = nil,
        originalSource: String? = nil,
        owner: StripeContracts7.Sources.Request.Create.Owner? = nil,
        receiver: StripeContracts7.Sources.Request.Create.Receiver? = nil,
        redirect: StripeContracts7.Sources.Request.Create.Redirect? = nil,
        sourceOrder: StripeContracts7.Sources.Request.Create.SourceOrder? = nil,
        statementDescriptor: String? = nil,
        token: String? = nil,
        type: String? = nil,
        usage: StripeContracts7.Sources.Request.Create.Usage? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Source {
        try await self.contract.sources.create(
            StripeContracts7.Sources.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts7.Sources.Request.Create(
                amount: amount,
                currency: currency,
                customer: customer,
                expand: expand,
                flow: flow,
                mandate: mandate,
                metadata: metadata,
                originalSource: originalSource,
                owner: owner,
                receiver: receiver,
                redirect: redirect,
                sourceOrder: sourceOrder,
                statementDescriptor: statementDescriptor,
                token: token,
                type: type,
                usage: usage
            )
        )
    }
}
