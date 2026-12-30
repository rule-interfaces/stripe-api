import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_7

extension Stripe {
    public struct Path: Sendable {
        package let contract: StripeContracts.API

        public init(_ api: StripeContracts.API) { contract = api }
    }
}

extension Stripe.Path {
    public struct Account: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var account: Stripe.Path.Account { .init(contract: contract) }
}

extension Stripe.Path.Account {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.Account { try await self.contract.account.get(StripeContracts2.Account.Request.GetQuery(expand: expand)) }
}
