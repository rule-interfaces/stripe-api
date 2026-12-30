public import Stripe_Calls_1
public import Stripe_Contracts_6
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path {
    public struct Price: Sendable {
        package let contract: StripeContracts.API
        package let price: String
    }
}

extension Stripe.Path {
    public func price(_ price: String) -> Stripe.Path.Price { .init(contract: contract, price: price) }
}

extension Stripe.Path.Price {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.Price {
        try await self.contract.prices.get(price: self.price, StripeContracts6.Prices.Request.GetQuery(expand: expand))
    }

    public func update(
        active: Bool? = nil,
        currencyOptions: Stripe.Change<[String: StripeContracts6.Prices.Request.Update.CurrencyOptions]>? = nil,
        expand: [String]? = nil,
        lookupKey: String? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        nickname: String? = nil,
        taxBehavior: StripeContracts6.Prices.Request.Update.TaxBehavior? = nil,
        transferLookupKey: Bool? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Price {
        try await self.contract.prices.update(
            price: self.price,
            StripeContracts6.Prices.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.Prices.Request.Update(
                active: active,
                currencyOptions: currencyOptions,
                expand: expand,
                lookupKey: lookupKey,
                metadata: metadata,
                nickname: nickname,
                taxBehavior: taxBehavior,
                transferLookupKey: transferLookupKey
            )
        )
    }
}
