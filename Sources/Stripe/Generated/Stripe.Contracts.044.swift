public import Stripe_Calls_1
public import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.Core {
    public struct AccountTokens: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.Core {
    public var accountTokens: Stripe.Path.V2.Core.AccountTokens { .init(contract: contract) }
}

extension Stripe.Path.V2.Core.AccountTokens {
    public func create(
        contactEmail: String? = nil,
        contactPhone: String? = nil,
        displayName: String? = nil,
        identity: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.V2CoreAccountToken {
        try await self.contract.v2.core.accountTokens.create(
            StripeContracts1.V2.Core.AccountTokens.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.Core.AccountTokens.Request.Create(contactEmail: contactEmail, contactPhone: contactPhone, displayName: displayName, identity: identity)
        )
    }
}
