public import Stripe_Calls_1
public import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.MoneyManagement.TestHelpers {
    public struct FinancialAddress: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.V2.MoneyManagement.TestHelpers {
    public func financialAddress(_ id: String) -> Stripe.Path.V2.MoneyManagement.TestHelpers.FinancialAddress { .init(contract: contract, id: id) }
}

extension Stripe.Path.V2.MoneyManagement.TestHelpers.FinancialAddress {
    public func credit(
        amount: StripeContracts1.V2.MoneyManagement.TestHelpers.FinancialAddresses.Request.Credit.Amount,
        network: StripeContracts1.V2.MoneyManagement.TestHelpers.FinancialAddresses.Request.Credit.Network,
        statementDescriptor: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementFinancialAddressCreditSimulation {
        try await self.contract.v2.moneyManagement.testHelpers.financialAddresses.credit(
            id: self.id,
            StripeContracts1.V2.MoneyManagement.TestHelpers.FinancialAddresses.Request.CreditHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.MoneyManagement.TestHelpers.FinancialAddresses.Request.Credit(amount: amount, network: network, statementDescriptor: statementDescriptor)
        )
    }
}
