public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GelatoEmailReport: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.GelatoEmailReport.Status
        public var email: String?
        public var error: Stripe.GelatoEmailReportError?

        public init(status: Stripe.GelatoEmailReport.Status, email: String? = nil, error: Stripe.GelatoEmailReportError? = nil) {
            self.status = status
            self.email = email
            self.error = error
        }
    }
}

extension Stripe.GelatoEmailReport.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unverified": .unverified
            case "verified": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unverified: "unverified"
        case .verified: "verified"
        case .other(let value): value
        }
    }
}

extension Stripe.GelatoEmailReport {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unverified
        case verified
        case other(String)
    }
}
