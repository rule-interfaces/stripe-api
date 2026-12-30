public import Coder
public import Decimal
public import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path.Climate {
    public struct Orders: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Climate {
    public var orders: Stripe.Path.Climate.Orders { .init(contract: contract) }
}

extension Stripe.Path.Climate.Orders {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts3.Climate.Orders.Reply.List {
        try await self.contract.climate.orders.list(StripeContracts3.Climate.Orders.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter))
    }

    public func create(
        product: String,
        amount: Int64? = nil,
        beneficiary: StripeContracts3.Climate.Orders.Request.Create.Beneficiary? = nil,
        currency: String? = nil,
        expand: [String]? = nil,
        metadata: [String: String]? = nil,
        metricTons: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.ClimateOrder {
        try await self.contract.climate.orders.create(
            StripeContracts3.Climate.Orders.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.Climate.Orders.Request.Create(product: product, amount: amount, beneficiary: beneficiary, currency: currency, expand: expand, metadata: metadata, metricTons: metricTons)
        )
    }
}
