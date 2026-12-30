public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryExtraCharge: Hashable, Sendable, JSON.Coded {
        public var amount: Int64?
        public var type: Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryExtraCharge.TypeValue?

        public init(amount: Int64? = nil, type: Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryExtraCharge.TypeValue? = nil) {
            self.amount = amount
            self.type = type
        }
    }
}

extension Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryExtraCharge.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gift_shop": .giftShop
            case "laundry": .laundry
            case "mini_bar": .miniBar
            case "other": .other
            case "phone": .phone
            case "restaurant": .restaurant
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .giftShop: "gift_shop"
        case .laundry: "laundry"
        case .miniBar: "mini_bar"
        case .other: "other"
        case .phone: "phone"
        case .restaurant: "restaurant"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryExtraCharge {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case giftShop
        case laundry
        case miniBar
        case other
        case phone
        case restaurant
        case otherValue(String)
    }
}
