public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GelatoSelfieReport: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.GelatoSelfieReport.Status
        public var document: String?
        public var error: Stripe.GelatoSelfieReportError?
        public var selfie: String?

        public init(status: Stripe.GelatoSelfieReport.Status, document: String? = nil, error: Stripe.GelatoSelfieReportError? = nil, selfie: String? = nil) {
            self.status = status
            self.document = document
            self.error = error
            self.selfie = selfie
        }
    }
}

extension Stripe.GelatoSelfieReport.Status {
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

extension Stripe.GelatoSelfieReport {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unverified
        case verified
        case other(String)
    }
}
