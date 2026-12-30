public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefundDestinationDetailsCard: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.RefundDestinationDetailsCard.TypeValue
        public var reference: String?
        public var referenceStatus: String?
        public var referenceType: String?

        public init(type: Stripe.RefundDestinationDetailsCard.TypeValue, reference: String? = nil, referenceStatus: String? = nil, referenceType: String? = nil) {
            self.type = type
            self.reference = reference
            self.referenceStatus = referenceStatus
            self.referenceType = referenceType
        }
    }
}

extension Stripe.RefundDestinationDetailsCard.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "refund": .refund
            case "reversal": .reversal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .refund: "refund"
        case .reversal: "reversal"
        case .other(let value): value
        }
    }
}

extension Stripe.RefundDestinationDetailsCard {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case refund
        case reversal
        case other(String)
    }
}
