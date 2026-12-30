public import Coder
public import ISO_4217
public import Stripe_Calls_1
public import Stripe_Contracts_9
public import Stripe_Types

extension Stripe.Path.Treasury {
    public struct OutboundPayments: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Treasury {
    public var outboundPayments: Stripe.Path.Treasury.OutboundPayments { .init(contract: contract) }
}

extension Stripe.Path.Treasury.OutboundPayments {
    public func list(
        financialAccount: String,
        created: StripeContracts9.Treasury.OutboundPayments.Request.ListQuery.Created? = nil,
        customer: String? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil,
        status: StripeContracts9.Treasury.OutboundPayments.Request.ListQuery.Status? = nil
    ) async throws(Stripe.Failure) -> StripeContracts9.Treasury.OutboundPayments.Reply.List {
        try await self.contract.treasury.outboundPayments.list(
            StripeContracts9.Treasury.OutboundPayments.Request.ListQuery(
                financialAccount: financialAccount,
                created: created,
                customer: customer,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                startingAfter: startingAfter,
                status: status
            )
        )
    }

    public func create(
        amount: Int64,
        currency: Coder::Coder.Text<ISO.`4217`.Code>,
        financialAccount: String,
        customer: String? = nil,
        description: String? = nil,
        destinationPaymentMethod: String? = nil,
        destinationPaymentMethodData: StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodData? = nil,
        destinationPaymentMethodOptions: StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodOptions? = nil,
        endUserDetails: StripeContracts9.Treasury.OutboundPayments.Request.Create.EndUserDetails? = nil,
        expand: [String]? = nil,
        metadata: [String: String]? = nil,
        statementDescriptor: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TreasuryOutboundPayment {
        try await self.contract.treasury.outboundPayments.create(
            StripeContracts9.Treasury.OutboundPayments.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.Treasury.OutboundPayments.Request.Create(
                amount: amount,
                currency: currency,
                financialAccount: financialAccount,
                customer: customer,
                description: description,
                destinationPaymentMethod: destinationPaymentMethod,
                destinationPaymentMethodData: destinationPaymentMethodData,
                destinationPaymentMethodOptions: destinationPaymentMethodOptions,
                endUserDetails: endUserDetails,
                expand: expand,
                metadata: metadata,
                statementDescriptor: statementDescriptor
            )
        )
    }
}
