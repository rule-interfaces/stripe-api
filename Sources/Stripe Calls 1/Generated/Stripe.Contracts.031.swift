import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.Billing {
    public struct CreditBalanceTransaction: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.Billing {
    public func creditBalanceTransaction(_ id: String) -> Stripe.Path.Billing.CreditBalanceTransaction { .init(contract: contract, id: id) }
}

extension Stripe.Path.Billing.CreditBalanceTransaction {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.BillingCreditBalanceTransaction {
        try await self.contract.billing.creditBalanceTransactions.get(id: self.id, StripeContracts2.Billing.CreditBalanceTransactions.Request.GetQuery(expand: expand))
    }
}
