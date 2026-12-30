public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalDeployPlanDeployPlanResourceMandatoryUpdateConfigurationV2: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.TerminalDeployPlanDeployPlanResourceMandatoryUpdateConfigurationV2.TypeValue
        public var deferred: Stripe.TerminalDeployPlanDeployPlanResourceDeferredMandatoryUpdateConfiguration?
        public var immediate: JSON?
        public var never: JSON?

        public init(
            type: Stripe.TerminalDeployPlanDeployPlanResourceMandatoryUpdateConfigurationV2.TypeValue,
            deferred: Stripe.TerminalDeployPlanDeployPlanResourceDeferredMandatoryUpdateConfiguration? = nil,
            immediate: JSON? = nil,
            never: JSON? = nil
        ) {
            self.type = type
            self.deferred = deferred
            self.immediate = immediate
            self.never = never
        }
    }
}

extension Stripe.TerminalDeployPlanDeployPlanResourceMandatoryUpdateConfigurationV2.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deferred": .deferred
            case "immediate": .immediate
            case "never": .never
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deferred: "deferred"
        case .immediate: "immediate"
        case .never: "never"
        case .other(let value): value
        }
    }
}

extension Stripe.TerminalDeployPlanDeployPlanResourceMandatoryUpdateConfigurationV2 {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deferred
        case immediate
        case never
        case other(String)
    }
}
