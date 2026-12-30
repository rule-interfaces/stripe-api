public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsAmountDetails: Hashable, Sendable, JSON.Coded {
        public var discountAmount: Int64?
        public var error: Stripe.PaymentFlowsAmountDetailsResourceError?
        public var lineItems: Stripe.PaymentFlowsAmountDetails.LineItems?
        public var shipping: Stripe.PaymentFlowsAmountDetailsResourceShipping?
        public var tax: Stripe.PaymentFlowsAmountDetailsResourceTax?
        public var tip: Stripe.PaymentFlowsAmountDetailsClientResourceTip?

        public init(
            discountAmount: Int64? = nil,
            error: Stripe.PaymentFlowsAmountDetailsResourceError? = nil,
            lineItems: Stripe.PaymentFlowsAmountDetails.LineItems? = nil,
            shipping: Stripe.PaymentFlowsAmountDetailsResourceShipping? = nil,
            tax: Stripe.PaymentFlowsAmountDetailsResourceTax? = nil,
            tip: Stripe.PaymentFlowsAmountDetailsClientResourceTip? = nil
        ) {
            self.discountAmount = discountAmount
            self.error = error
            self.lineItems = lineItems
            self.shipping = shipping
            self.tax = tax
            self.tip = tip
        }
    }
}

extension Stripe.PaymentFlowsAmountDetails.LineItems.Object {
    public var description: String { rawValue }
}

extension Stripe.PaymentFlowsAmountDetails.LineItems {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension Stripe.PaymentFlowsAmountDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItems: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.PaymentIntentAmountDetailsLineItem]
        public var hasMore: Bool
        public let object: Stripe.PaymentFlowsAmountDetails.LineItems.Object
        public var url: String

        public init(data: [Stripe.PaymentIntentAmountDetailsLineItem], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.PaymentIntentAmountDetailsLineItem], hasMore: Bool, object: Stripe.PaymentFlowsAmountDetails.LineItems.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}
