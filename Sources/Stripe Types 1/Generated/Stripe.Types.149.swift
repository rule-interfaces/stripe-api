public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GelatoEmailReportError: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.GelatoEmailReportError.Code?
        public var reason: String?

        public init(code: Stripe.GelatoEmailReportError.Code? = nil, reason: String? = nil) {
            self.code = code
            self.reason = reason
        }
    }
}

extension Stripe.GelatoEmailReportError.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email_unverified_other": .emailUnverifiedOther
            case "email_verification_declined": .emailVerificationDeclined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .emailUnverifiedOther: "email_unverified_other"
        case .emailVerificationDeclined: "email_verification_declined"
        case .other(let value): value
        }
    }
}

extension Stripe.GelatoEmailReportError {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case emailUnverifiedOther
        case emailVerificationDeclined
        case other(String)
    }
}
