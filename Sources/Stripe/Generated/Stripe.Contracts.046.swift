public import Stripe_Calls_1
public import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.Core {
    public struct ClaimableSandboxes: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.Core {
    public var claimableSandboxes: Stripe.Path.V2.Core.ClaimableSandboxes { .init(contract: contract) }
}

extension Stripe.Path.V2.Core.ClaimableSandboxes {
    public func create(
        enableMcpAccess: Bool,
        onboardingLinkDetails: StripeContracts1.V2.Core.ClaimableSandboxes.Request.Create.OnboardingLinkDetails,
        prefill: StripeContracts1.V2.Core.ClaimableSandboxes.Request.Create.Prefill,
        channel: StripeContracts1.V2.Core.ClaimableSandboxes.Request.Create.Channel? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.V2CoreClaimableSandbox {
        try await self.contract.v2.core.claimableSandboxes.create(
            StripeContracts1.V2.Core.ClaimableSandboxes.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.Core.ClaimableSandboxes.Request.Create(enableMcpAccess: enableMcpAccess, onboardingLinkDetails: onboardingLinkDetails, prefill: prefill, channel: channel)
        )
    }
}
