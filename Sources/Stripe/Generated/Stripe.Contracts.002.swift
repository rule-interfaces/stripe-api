public import Coder
public import ISO_4217
public import Stripe_Calls_1
import Stripe_Contracts_9
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.TestHelpers {
    public struct Customer: Sendable {
        package let contract: StripeContracts.API
        package let customer: String
    }
}

extension Stripe.Path.TestHelpers {
    public func customer(_ customer: String) -> Stripe.Path.TestHelpers.Customer { .init(contract: contract, customer: customer) }
}

extension Stripe.Path.TestHelpers.Customer {
    public func fundCashBalance(
        amount: Int64,
        currency: Coder::Coder.Text<ISO.`4217`.Code>,
        expand: [String]? = nil,
        reference: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.CustomerCashBalanceTransaction {
        try await self.contract.testHelpers.customers.fundCashBalance(
            customer: self.customer,
            StripeContracts9.TestHelpers.Customers.Request.FundCashBalanceHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Customers.Request.FundCashBalance(amount: amount, currency: currency, expand: expand, reference: reference)
        )
    }
}
