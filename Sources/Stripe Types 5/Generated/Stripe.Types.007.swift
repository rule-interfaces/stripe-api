public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentAmountDetailsLineItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: Stripe.PaymentIntentAmountDetailsLineItem.Object
        public var productName: String
        public var quantity: Int64
        public var unitCost: Int64
        public var discountAmount: Int64?
        public var paymentMethodOptions: Stripe.PaymentFlowsAmountDetailsResourceLineItemsListResourceLineItemResourcePaymentMethodOptions?
        public var productCode: String?
        public var tax: Stripe.PaymentFlowsAmountDetailsResourceLineItemsListResourceLineItemResourceTax?
        public var unitOfMeasure: String?

        public init(
            id: String,
            productName: String,
            quantity: Int64,
            unitCost: Int64,
            discountAmount: Int64? = nil,
            paymentMethodOptions: Stripe.PaymentFlowsAmountDetailsResourceLineItemsListResourceLineItemResourcePaymentMethodOptions? = nil,
            productCode: String? = nil,
            tax: Stripe.PaymentFlowsAmountDetailsResourceLineItemsListResourceLineItemResourceTax? = nil,
            unitOfMeasure: String? = nil
        ) {
            self.id = id
            self.productName = productName
            self.quantity = quantity
            self.unitCost = unitCost
            self.discountAmount = discountAmount
            self.paymentMethodOptions = paymentMethodOptions
            self.productCode = productCode
            self.tax = tax
            self.unitOfMeasure = unitOfMeasure
            self.object = .paymentIntentAmountDetailsLineItem
        }

        private init(
            id: String,
            object: Stripe.PaymentIntentAmountDetailsLineItem.Object,
            productName: String,
            quantity: Int64,
            unitCost: Int64,
            discountAmount: Int64?,
            paymentMethodOptions: Stripe.PaymentFlowsAmountDetailsResourceLineItemsListResourceLineItemResourcePaymentMethodOptions?,
            productCode: String?,
            tax: Stripe.PaymentFlowsAmountDetailsResourceLineItemsListResourceLineItemResourceTax?,
            unitOfMeasure: String?
        ) {
            self.id = id
            self.object = object
            self.productName = productName
            self.quantity = quantity
            self.unitCost = unitCost
            self.discountAmount = discountAmount
            self.paymentMethodOptions = paymentMethodOptions
            self.productCode = productCode
            self.tax = tax
            self.unitOfMeasure = unitOfMeasure
        }
    }
}

extension Stripe.PaymentIntentAmountDetailsLineItem.Object {
    public var description: String { rawValue }
}

extension Stripe.PaymentIntentAmountDetailsLineItem {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paymentIntentAmountDetailsLineItem = "payment_intent_amount_details_line_item"
    }
}
