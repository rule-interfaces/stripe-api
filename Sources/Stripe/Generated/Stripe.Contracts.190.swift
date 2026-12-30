public import Stripe_Calls_1
import Stripe_Contracts_7
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path.Source {
    public struct MandateNotification: Sendable {
        package let contract: StripeContracts.API
        package let source: String
        package let mandateNotification: String
    }
}

extension Stripe.Path.Source {
    public func mandateNotification(_ mandateNotification: String) -> Stripe.Path.Source.MandateNotification { .init(contract: contract, source: source, mandateNotification: mandateNotification) }
}

extension Stripe.Path.Source.MandateNotification {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.SourceMandateNotification {
        try await self.contract.sources.mandateNotifications.get(
            source: self.source,
            mandateNotification: self.mandateNotification,
            StripeContracts7.Sources.MandateNotifications.Request.GetQuery(expand: expand)
        )
    }
}
