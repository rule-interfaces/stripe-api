public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingAuthorizationThreeDSecure: Hashable, Sendable, JSON.Coded {
        public var result: Stripe.IssuingAuthorizationThreeDSecure.Result

        public init(result: Stripe.IssuingAuthorizationThreeDSecure.Result) {
            self.result = result
        }
    }
}

extension Stripe.IssuingAuthorizationThreeDSecure.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "attempt_acknowledged": .attemptAcknowledged
            case "authenticated": .authenticated
            case "failed": .failed
            case "required": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .attemptAcknowledged: "attempt_acknowledged"
        case .authenticated: "authenticated"
        case .failed: "failed"
        case .required: "required"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingAuthorizationThreeDSecure {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case attemptAcknowledged
        case authenticated
        case failed
        case required
        case other(String)
    }
}
