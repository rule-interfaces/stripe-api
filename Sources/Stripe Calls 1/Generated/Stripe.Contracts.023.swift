public import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.Billing {
    public struct CreditBalanceSummary: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Billing {
    public var creditBalanceSummary: Stripe.Path.Billing.CreditBalanceSummary { .init(contract: contract) }
}

extension Stripe.Path.Billing.CreditBalanceSummary {
    public func get(
        filter: StripeContracts2.Billing.CreditBalanceSummary.Request.GetQuery.Filter,
        customer: String? = nil,
        customerAccount: String? = nil,
        expand: [String]? = nil
    ) async throws(Stripe.Failure) -> Stripe.BillingCreditBalanceSummary {
        try await self.contract.billing.creditBalanceSummary.get(
            StripeContracts2.Billing.CreditBalanceSummary.Request.GetQuery(filter: filter, customer: customer, customerAccount: customerAccount, expand: expand)
        )
    }
}
