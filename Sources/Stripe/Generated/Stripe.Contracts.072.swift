public import Stripe_Calls_1
import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.MoneyManagement {
    public struct PayoutMethodsBankAccountSpec: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.MoneyManagement {
    public var payoutMethodsBankAccountSpec: Stripe.Path.V2.MoneyManagement.PayoutMethodsBankAccountSpec { .init(contract: contract) }
}

extension Stripe.Path.V2.MoneyManagement.PayoutMethodsBankAccountSpec {
    public func get(countries: [String]? = nil) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementPayoutMethodsBankAccountSpec {
        try await self.contract.v2.moneyManagement.payoutMethodsBankAccountSpec.get(StripeContracts1.V2.MoneyManagement.PayoutMethodsBankAccountSpec.Request.GetQuery(countries: countries))
    }
}
