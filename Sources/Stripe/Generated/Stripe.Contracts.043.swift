public import Stripe_Calls_1
public import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.Core {
    public struct AccountLinks: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.Core {
    public var accountLinks: Stripe.Path.V2.Core.AccountLinks { .init(contract: contract) }
}

extension Stripe.Path.V2.Core.AccountLinks {
    public func create(account: String, useCase: StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.V2CoreAccountLink {
        try await self.contract.v2.core.accountLinks.create(
            StripeContracts1.V2.Core.AccountLinks.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.Core.AccountLinks.Request.Create(account: account, useCase: useCase)
        )
    }
}
