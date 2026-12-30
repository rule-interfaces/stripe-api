public import Stripe_Contracts_2
public import Stripe_Types

extension Stripe.Path.Billing {
    public struct CreditBalanceTransactions: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Billing {
    public var creditBalanceTransactions: Stripe.Path.Billing.CreditBalanceTransactions { .init(contract: contract) }
}

extension Stripe.Path.Billing.CreditBalanceTransactions {
    public func list(
        creditGrant: String? = nil,
        customer: String? = nil,
        customerAccount: String? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts2.Billing.CreditBalanceTransactions.Reply.List {
        try await self.contract.billing.creditBalanceTransactions.list(
            StripeContracts2.Billing.CreditBalanceTransactions.Request.ListQuery(
                creditGrant: creditGrant,
                customer: customer,
                customerAccount: customerAccount,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                startingAfter: startingAfter
            )
        )
    }
}
