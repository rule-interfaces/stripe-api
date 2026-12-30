public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountPaypayPaymentsSettings: Hashable, Sendable, JSON.Coded {
        public var additionalFiles: [String]?
        public var goodsType: Stripe.AccountPaypayPaymentsSettings.GoodsType?
        public var site: Stripe.AccountPaypaySiteSettings?

        public init(additionalFiles: [String]? = nil, goodsType: Stripe.AccountPaypayPaymentsSettings.GoodsType? = nil, site: Stripe.AccountPaypaySiteSettings? = nil) {
            self.additionalFiles = additionalFiles
            self.goodsType = goodsType
            self.site = site
        }
    }
}

extension Stripe.AccountPaypayPaymentsSettings.GoodsType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "digital_content": .digitalContent
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .digitalContent: "digital_content"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.AccountPaypayPaymentsSettings {
    public enum GoodsType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case digitalContent
        case other
        case otherValue(String)
    }
}
