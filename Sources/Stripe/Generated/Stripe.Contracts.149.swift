public import Stripe_Calls_1
import Stripe_Contracts_4
public import Stripe_Types
public import Stripe_Types_1

extension Stripe.Path {
    public struct Rate: Sendable {
        package let contract: StripeContracts.API
        package let rateId: String
    }
}

extension Stripe.Path {
    public func rate(_ rateId: String) -> Stripe.Path.Rate { .init(contract: contract, rateId: rateId) }
}

extension Stripe.Path.Rate {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.ExchangeRate {
        try await self.contract.exchangeRates.get(rateId: self.rateId, StripeContracts4.ExchangeRates.Request.GetQuery(expand: expand))
    }
}
