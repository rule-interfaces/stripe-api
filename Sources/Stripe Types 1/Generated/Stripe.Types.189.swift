public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsAmountDetailsResourceError: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.PaymentFlowsAmountDetailsResourceError.Code?
        public var message: String?

        public init(code: Stripe.PaymentFlowsAmountDetailsResourceError.Code? = nil, message: String? = nil) {
            self.code = code
            self.message = message
        }
    }
}

extension Stripe.PaymentFlowsAmountDetailsResourceError.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "amount_details_amount_mismatch": .amountDetailsAmountMismatch
            case "amount_details_tax_shipping_discount_greater_than_amount": .amountDetailsTaxShippingDiscountGreaterThanAmount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amountDetailsAmountMismatch: "amount_details_amount_mismatch"
        case .amountDetailsTaxShippingDiscountGreaterThanAmount: "amount_details_tax_shipping_discount_greater_than_amount"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentFlowsAmountDetailsResourceError {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amountDetailsAmountMismatch
        case amountDetailsTaxShippingDiscountGreaterThanAmount
        case other(String)
    }
}
