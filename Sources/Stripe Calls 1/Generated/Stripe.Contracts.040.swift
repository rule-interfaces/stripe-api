public import Coder
public import ISO_4217
public import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct Charges: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var charges: Stripe.Path.Charges { .init(contract: contract) }
}

extension Stripe.Path.Charges {
    public func list(
        created: StripeContracts3.Charges.Request.ListQuery.Created? = nil,
        customer: String? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        paymentIntent: String? = nil,
        startingAfter: String? = nil,
        transferGroup: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts3.Charges.Reply.List {
        try await self.contract.charges.list(
            StripeContracts3.Charges.Request.ListQuery(
                created: created,
                customer: customer,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                paymentIntent: paymentIntent,
                startingAfter: startingAfter,
                transferGroup: transferGroup
            )
        )
    }

    public func create(
        amount: Int64? = nil,
        applicationFee: Int64? = nil,
        applicationFeeAmount: Int64? = nil,
        capture: Bool? = nil,
        card: StripeContracts3.Charges.Request.Create.Card? = nil,
        currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
        customer: String? = nil,
        description: String? = nil,
        destination: StripeContracts3.Charges.Request.Create.Destination? = nil,
        expand: [String]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        onBehalfOf: String? = nil,
        radarOptions: StripeContracts3.Charges.Request.Create.RadarOptions? = nil,
        receiptEmail: String? = nil,
        shipping: StripeContracts3.Charges.Request.Create.Shipping? = nil,
        source: String? = nil,
        statementDescriptor: String? = nil,
        statementDescriptorSuffix: String? = nil,
        transferData: StripeContracts3.Charges.Request.Create.TransferData? = nil,
        transferGroup: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Charge {
        try await self.contract.charges.create(
            StripeContracts3.Charges.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.Charges.Request.Create(
                amount: amount,
                applicationFee: applicationFee,
                applicationFeeAmount: applicationFeeAmount,
                capture: capture,
                card: card,
                currency: currency,
                customer: customer,
                description: description,
                destination: destination,
                expand: expand,
                metadata: metadata,
                onBehalfOf: onBehalfOf,
                radarOptions: radarOptions,
                receiptEmail: receiptEmail,
                shipping: shipping,
                source: source,
                statementDescriptor: statementDescriptor,
                statementDescriptorSuffix: statementDescriptorSuffix,
                transferData: transferData,
                transferGroup: transferGroup
            )
        )
    }
}
