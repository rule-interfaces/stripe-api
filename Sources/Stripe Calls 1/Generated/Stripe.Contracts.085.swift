import Stripe_Contracts_4
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path.Forwarding {
    public struct Request: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.Forwarding {
    public func request(_ id: String) -> Stripe.Path.Forwarding.Request { .init(contract: contract, id: id) }
}

extension Stripe.Path.Forwarding.Request {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.ForwardingRequest {
        try await self.contract.forwarding.requests.get(id: self.id, StripeContracts4.Forwarding.Requests.Request.GetQuery(expand: expand))
    }
}
