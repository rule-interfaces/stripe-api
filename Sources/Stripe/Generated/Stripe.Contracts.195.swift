public import Stripe_Calls_1
import Stripe_Contracts_7
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.Subscription {
    public struct Discount: Sendable {
        package let contract: StripeContracts.API
        package let subscription: String
    }
}

extension Stripe.Path.Subscription {
    public var discount: Stripe.Path.Subscription.Discount { .init(contract: contract, subscription: subscription) }
}

extension Stripe.Path.Subscription.Discount {
    public func delete() async throws(Stripe.Failure) -> Stripe.DeletedDiscount { try await self.contract.subscriptions.discount.delete(subscription: self.subscription) }
}
