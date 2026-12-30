public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeDSecureStandaloneResourceChannel: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.ThreeDSecureStandaloneResourceChannel.TypeValue
        public var browser: Stripe.ThreeDSecureStandaloneResourceBrowserDetails?
        public var threeRI: Stripe.ThreeDSecureStandaloneResourceThreeRiDetails?

        public init(
            type: Stripe.ThreeDSecureStandaloneResourceChannel.TypeValue,
            browser: Stripe.ThreeDSecureStandaloneResourceBrowserDetails? = nil,
            threeRI: Stripe.ThreeDSecureStandaloneResourceThreeRiDetails? = nil
        ) {
            self.type = type
            self.browser = browser
            self.threeRI = threeRI
        }
    }
}

extension Stripe.ThreeDSecureStandaloneResourceChannel.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "browser": .browser
            case "three_r_i": .threeRI
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .browser: "browser"
        case .threeRI: "three_r_i"
        case .other(let value): value
        }
    }
}

extension Stripe.ThreeDSecureStandaloneResourceChannel {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case browser
        case threeRI
        case other(String)
    }
}
