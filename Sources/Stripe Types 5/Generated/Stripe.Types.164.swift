public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingDisputeNotReceivedEvidence: Hashable, Sendable, JSON.Coded {
        public var additionalDocumentation: Stripe.Expandable<Stripe.File>?
        public var expectedAt: Int64?
        public var explanation: String?
        public var productDescription: String?
        public var productType: Stripe.IssuingDisputeNotReceivedEvidence.ProductType?

        public init(
            additionalDocumentation: Stripe.Expandable<Stripe.File>? = nil,
            expectedAt: Int64? = nil,
            explanation: String? = nil,
            productDescription: String? = nil,
            productType: Stripe.IssuingDisputeNotReceivedEvidence.ProductType? = nil
        ) {
            self.additionalDocumentation = additionalDocumentation
            self.expectedAt = expectedAt
            self.explanation = explanation
            self.productDescription = productDescription
            self.productType = productType
        }
    }
}

extension Stripe.IssuingDisputeNotReceivedEvidence.ProductType {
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

extension Stripe.IssuingDisputeNotReceivedEvidence {
    public enum ProductType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merchandise
        case service
        case other(String)
    }
}
