public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortalFlowsFlowAfterCompletion: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.PortalFlowsFlowAfterCompletion.TypeValue
        public var hostedConfirmation: Stripe.PortalFlowsAfterCompletionHostedConfirmation?
        public var redirect: Stripe.PortalFlowsAfterCompletionRedirect?

        public init(
            type: Stripe.PortalFlowsFlowAfterCompletion.TypeValue,
            hostedConfirmation: Stripe.PortalFlowsAfterCompletionHostedConfirmation? = nil,
            redirect: Stripe.PortalFlowsAfterCompletionRedirect? = nil
        ) {
            self.type = type
            self.hostedConfirmation = hostedConfirmation
            self.redirect = redirect
        }
    }
}

extension Stripe.PortalFlowsFlowAfterCompletion.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hosted_confirmation": .hostedConfirmation
            case "portal_homepage": .portalHomepage
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hostedConfirmation: "hosted_confirmation"
        case .portalHomepage: "portal_homepage"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension Stripe.PortalFlowsFlowAfterCompletion {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hostedConfirmation
        case portalHomepage
        case redirect
        case other(String)
    }
}
