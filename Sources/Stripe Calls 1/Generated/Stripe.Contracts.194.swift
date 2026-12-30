public import Stripe_Contracts_8
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path.Terminal {
    public struct OnboardingLinks: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Terminal {
    public var onboardingLinks: Stripe.Path.Terminal.OnboardingLinks { .init(contract: contract) }
}

extension Stripe.Path.Terminal.OnboardingLinks {
    public func create(
        linkOptions: StripeContracts8.Terminal.OnboardingLinks.Request.Create.LinkOptions,
        expand: [String]? = nil,
        onBehalfOf: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TerminalOnboardingLink {
        try await self.contract.terminal.onboardingLinks.create(
            StripeContracts8.Terminal.OnboardingLinks.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Terminal.OnboardingLinks.Request.Create(linkOptions: linkOptions, expand: expand, onBehalfOf: onBehalfOf)
        )
    }
}
