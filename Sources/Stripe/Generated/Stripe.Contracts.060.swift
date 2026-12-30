public import Stripe_Calls_1
public import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.Core {
    public struct ClaimableSandbox: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.V2.Core {
    public func claimableSandbox(_ id: String) -> Stripe.Path.V2.Core.ClaimableSandbox { .init(contract: contract, id: id) }
}

extension Stripe.Path.V2.Core.ClaimableSandbox {
    public func get(include: [String]? = nil) async throws(Stripe.Failure) -> Stripe.V2CoreClaimableSandbox {
        try await self.contract.v2.core.claimableSandboxes.get(id: self.id, StripeContracts1.V2.Core.ClaimableSandboxes.Request.GetQuery(include: include))
    }

    public func renewOnboardingLink(
        onboardingLinkDetails: StripeContracts1.V2.Core.ClaimableSandboxes.Request.RenewOnboardingLink.OnboardingLinkDetails? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.V2CoreClaimableSandbox {
        try await self.contract.v2.core.claimableSandboxes.renewOnboardingLink(
            id: self.id,
            StripeContracts1.V2.Core.ClaimableSandboxes.Request.RenewOnboardingLinkHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.Core.ClaimableSandboxes.Request.RenewOnboardingLink(onboardingLinkDetails: onboardingLinkDetails)
        )
    }
}
