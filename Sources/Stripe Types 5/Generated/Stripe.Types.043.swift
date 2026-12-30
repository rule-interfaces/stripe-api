public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisputeEvidenceDetails: Hashable, Sendable, JSON.Coded {
        public var enhancedEligibility: Stripe.DisputeEnhancedEligibility
        public var hasEvidence: Bool
        public var pastDue: Bool
        public var submissionCount: Int64
        public var appealMethod: Stripe.DisputeEvidenceDetails.AppealMethod?
        public var dueBy: Int64?
        public var submissionMethod: Stripe.DisputeEvidenceDetails.SubmissionMethod?

        public init(
            enhancedEligibility: Stripe.DisputeEnhancedEligibility,
            hasEvidence: Bool,
            pastDue: Bool,
            submissionCount: Int64,
            appealMethod: Stripe.DisputeEvidenceDetails.AppealMethod? = nil,
            dueBy: Int64? = nil,
            submissionMethod: Stripe.DisputeEvidenceDetails.SubmissionMethod? = nil
        ) {
            self.enhancedEligibility = enhancedEligibility
            self.hasEvidence = hasEvidence
            self.pastDue = pastDue
            self.submissionCount = submissionCount
            self.appealMethod = appealMethod
            self.dueBy = dueBy
            self.submissionMethod = submissionMethod
        }
    }
}

extension Stripe.DisputeEvidenceDetails.AppealMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "manual": .manual
            case "not_applicable": .notApplicable
            case "not_submitted": .notSubmitted
            case "smart_disputes": .smartDisputes
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .manual: "manual"
        case .notApplicable: "not_applicable"
        case .notSubmitted: "not_submitted"
        case .smartDisputes: "smart_disputes"
        case .other(let value): value
        }
    }
}

extension Stripe.DisputeEvidenceDetails.SubmissionMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "manual": .manual
            case "not_submitted": .notSubmitted
            case "smart_disputes": .smartDisputes
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .manual: "manual"
        case .notSubmitted: "not_submitted"
        case .smartDisputes: "smart_disputes"
        case .other(let value): value
        }
    }
}

extension Stripe.DisputeEvidenceDetails {
    public enum AppealMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case manual
        case notApplicable
        case notSubmitted
        case smartDisputes
        case other(String)
    }
}

extension Stripe.DisputeEvidenceDetails {
    public enum SubmissionMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case manual
        case notSubmitted
        case smartDisputes
        case other(String)
    }
}
