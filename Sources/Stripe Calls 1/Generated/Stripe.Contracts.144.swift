import Stripe_Contracts_6
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.Radar {
    public struct EarlyFraudWarning: Sendable {
        package let contract: StripeContracts.API
        package let earlyFraudWarning: String
    }
}

extension Stripe.Path.Radar {
    public func earlyFraudWarning(_ earlyFraudWarning: String) -> Stripe.Path.Radar.EarlyFraudWarning { .init(contract: contract, earlyFraudWarning: earlyFraudWarning) }
}

extension Stripe.Path.Radar.EarlyFraudWarning {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.RadarEarlyFraudWarning {
        try await self.contract.radar.earlyFraudWarnings.get(earlyFraudWarning: self.earlyFraudWarning, StripeContracts6.Radar.EarlyFraudWarnings.Request.GetQuery(expand: expand))
    }
}
