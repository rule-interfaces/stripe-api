public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsPrivatePaymentMethodsPaypalAmountDetailsLineItemPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var category: Stripe.PaymentFlowsPrivatePaymentMethodsPaypalAmountDetailsLineItemPaymentMethodOptions.Category?
        public var description: String?
        public var soldBy: String?

        public init(category: Stripe.PaymentFlowsPrivatePaymentMethodsPaypalAmountDetailsLineItemPaymentMethodOptions.Category? = nil, description: String? = nil, soldBy: String? = nil) {
            self.category = category
            self.description = description
            self.soldBy = soldBy
        }
    }
}

extension Stripe.PaymentFlowsPrivatePaymentMethodsPaypalAmountDetailsLineItemPaymentMethodOptions.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "digital_goods": .digitalGoods
            case "donation": .donation
            case "physical_goods": .physicalGoods
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .digitalGoods: "digital_goods"
        case .donation: "donation"
        case .physicalGoods: "physical_goods"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentFlowsPrivatePaymentMethodsPaypalAmountDetailsLineItemPaymentMethodOptions {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case digitalGoods
        case donation
        case physicalGoods
        case other(String)
    }
}
