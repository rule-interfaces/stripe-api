public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerificationSessionRedaction: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.VerificationSessionRedaction.Status

        public init(status: Stripe.VerificationSessionRedaction.Status) {
            self.status = status
        }
    }
}

extension Stripe.VerificationSessionRedaction.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "processing": .processing
            case "redacted": .redacted
            case "validated": .validated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .processing: "processing"
        case .redacted: "redacted"
        case .validated: "validated"
        case .other(let value): value
        }
    }
}

extension Stripe.VerificationSessionRedaction {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case processing
        case redacted
        case validated
        case other(String)
    }
}
