public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalOnboardingLink: Hashable, Sendable, JSON.Coded {
        public var linkOptions: Stripe.TerminalOnboardingLinkLinkOptions
        public let linkType: Stripe.TerminalOnboardingLink.LinkType
        public let object: Stripe.TerminalOnboardingLink.Object
        public var redirectUrl: String
        public var onBehalfOf: String?

        public init(linkOptions: Stripe.TerminalOnboardingLinkLinkOptions, redirectUrl: String, onBehalfOf: String? = nil) {
            self.linkOptions = linkOptions
            self.redirectUrl = redirectUrl
            self.onBehalfOf = onBehalfOf
            self.linkType = .appleTermsAndConditions
            self.object = .terminalOnboardingLink
        }

        private init(
            linkOptions: Stripe.TerminalOnboardingLinkLinkOptions,
            linkType: Stripe.TerminalOnboardingLink.LinkType,
            object: Stripe.TerminalOnboardingLink.Object,
            redirectUrl: String,
            onBehalfOf: String?
        ) {
            self.linkOptions = linkOptions
            self.linkType = linkType
            self.object = object
            self.redirectUrl = redirectUrl
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension Stripe.TerminalOnboardingLink.LinkType {
    public var description: String { rawValue }
}

extension Stripe.TerminalOnboardingLink.Object {
    public var description: String { rawValue }
}

extension Stripe.TerminalOnboardingLink {
    public enum LinkType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appleTermsAndConditions = "apple_terms_and_conditions"
    }
}

extension Stripe.TerminalOnboardingLink {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case terminalOnboardingLink = "terminal.onboarding_link"
    }
}
