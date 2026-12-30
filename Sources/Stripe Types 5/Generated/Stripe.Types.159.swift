public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingDisputeCanceledEvidence: Hashable, Sendable, JSON.Coded {
        public var additionalDocumentation: Stripe.Expandable<Stripe.File>?
        public var canceledAt: Int64?
        public var cancellationPolicyProvided: Bool?
        public var cancellationReason: String?
        public var expectedAt: Int64?
        public var explanation: String?
        public var productDescription: String?
        public var productType: Stripe.IssuingDisputeCanceledEvidence.ProductType?
        public var returnStatus: Stripe.IssuingDisputeCanceledEvidence.ReturnStatus?
        public var returnedAt: Int64?

        public init(
            additionalDocumentation: Stripe.Expandable<Stripe.File>? = nil,
            canceledAt: Int64? = nil,
            cancellationPolicyProvided: Bool? = nil,
            cancellationReason: String? = nil,
            expectedAt: Int64? = nil,
            explanation: String? = nil,
            productDescription: String? = nil,
            productType: Stripe.IssuingDisputeCanceledEvidence.ProductType? = nil,
            returnStatus: Stripe.IssuingDisputeCanceledEvidence.ReturnStatus? = nil,
            returnedAt: Int64? = nil
        ) {
            self.additionalDocumentation = additionalDocumentation
            self.canceledAt = canceledAt
            self.cancellationPolicyProvided = cancellationPolicyProvided
            self.cancellationReason = cancellationReason
            self.expectedAt = expectedAt
            self.explanation = explanation
            self.productDescription = productDescription
            self.productType = productType
            self.returnStatus = returnStatus
            self.returnedAt = returnedAt
        }
    }
}

extension Stripe.IssuingDisputeCanceledEvidence.ProductType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "merchandise": .merchandise
            case "service": .service
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .merchandise: "merchandise"
        case .service: "service"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingDisputeCanceledEvidence.ReturnStatus {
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

extension Stripe.IssuingDisputeCanceledEvidence {
    public enum ProductType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merchandise
        case service
        case other(String)
    }
}

extension Stripe.IssuingDisputeCanceledEvidence {
    public enum ReturnStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merchantRejected
        case successful
        case other(String)
    }
}
