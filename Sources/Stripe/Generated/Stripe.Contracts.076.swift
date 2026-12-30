public import Stripe_Calls_1

extension Stripe.Path.V2.MoneyManagement.TestHelpers {
    public struct FinancialAddresses: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.MoneyManagement.TestHelpers {
    public var financialAddresses: Stripe.Path.V2.MoneyManagement.TestHelpers.FinancialAddresses { .init(contract: contract) }
}
