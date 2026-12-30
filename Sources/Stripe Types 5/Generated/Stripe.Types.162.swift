public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingDisputeMerchandiseNotAsDescribedEvidence: Hashable, Sendable, JSON.Coded {
        public var additionalDocumentation: Stripe.Expandable<Stripe.File>?
        public var explanation: String?
        public var receivedAt: Int64?
        public var returnDescription: String?
        public var returnStatus: Stripe.IssuingDisputeMerchandiseNotAsDescribedEvidence.ReturnStatus?
        public var returnedAt: Int64?

        public init(
            additionalDocumentation: Stripe.Expandable<Stripe.File>? = nil,
            explanation: String? = nil,
            receivedAt: Int64? = nil,
            returnDescription: String? = nil,
            returnStatus: Stripe.IssuingDisputeMerchandiseNotAsDescribedEvidence.ReturnStatus? = nil,
            returnedAt: Int64? = nil
        ) {
            self.additionalDocumentation = additionalDocumentation
            self.explanation = explanation
            self.receivedAt = receivedAt
            self.returnDescription = returnDescription
            self.returnStatus = returnStatus
            self.returnedAt = returnedAt
        }
    }
}

extension Stripe.IssuingDisputeMerchandiseNotAsDescribedEvidence.ReturnStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "merchant_rejected": .merchantRejected
            case "successful": .successful
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .merchantRejected: "merchant_rejected"
        case .successful: "successful"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingDisputeMerchandiseNotAsDescribedEvidence {
    public enum ReturnStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merchantRejected
        case successful
        case other(String)
    }
}
