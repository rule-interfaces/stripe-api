public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingDisputeOtherEvidence: Hashable, Sendable, JSON.Coded {
        public var additionalDocumentation: Stripe.Expandable<Stripe.File>?
        public var explanation: String?
        public var productDescription: String?
        public var productType: Stripe.IssuingDisputeOtherEvidence.ProductType?

        public init(
            additionalDocumentation: Stripe.Expandable<Stripe.File>? = nil,
            explanation: String? = nil,
            productDescription: String? = nil,
            productType: Stripe.IssuingDisputeOtherEvidence.ProductType? = nil
        ) {
            self.additionalDocumentation = additionalDocumentation
            self.explanation = explanation
            self.productDescription = productDescription
            self.productType = productType
        }
    }
}

extension Stripe.IssuingDisputeOtherEvidence.ProductType {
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

extension Stripe.IssuingDisputeOtherEvidence {
    public enum ProductType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merchandise
        case service
        case other(String)
    }
}
