public import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path {
    public struct BalanceSettings: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var balanceSettings: Stripe.Path.BalanceSettings { .init(contract: contract) }
}

extension Stripe.Path.BalanceSettings {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.BalanceSettings {
        try await self.contract.balanceSettings.get(StripeContracts2.BalanceSettings.Request.GetQuery(expand: expand))
    }

    public func update(
        expand: [String]? = nil,
        payments: StripeContracts2.BalanceSettings.Request.Update.Payments? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.BalanceSettings {
        try await self.contract.balanceSettings.update(
            StripeContracts2.BalanceSettings.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.BalanceSettings.Request.Update(expand: expand, payments: payments)
        )
    }
}
