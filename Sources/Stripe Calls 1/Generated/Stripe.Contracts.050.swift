public import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path.Climate {
    public struct Order: Sendable {
        package let contract: StripeContracts.API
        package let order: String
    }
}

extension Stripe.Path.Climate {
    public func order(_ order: String) -> Stripe.Path.Climate.Order { .init(contract: contract, order: order) }
}

extension Stripe.Path.Climate.Order {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.ClimateOrder {
        try await self.contract.climate.orders.get(order: self.order, StripeContracts3.Climate.Orders.Request.GetQuery(expand: expand))
    }

    public func update(
        beneficiary: Stripe.Change<StripeContracts3.Climate.Orders.Request.Update.Beneficiary>? = nil,
        expand: [String]? = nil,
        metadata: [String: String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.ClimateOrder {
        try await self.contract.climate.orders.update(
            order: self.order,
            StripeContracts3.Climate.Orders.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.Climate.Orders.Request.Update(beneficiary: beneficiary, expand: expand, metadata: metadata)
        )
    }

    public func cancel(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.ClimateOrder {
        try await self.contract.climate.orders.cancel(
            order: self.order,
            StripeContracts3.Climate.Orders.Request.CancelHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.Climate.Orders.Request.Cancel(expand: expand)
        )
    }
}
