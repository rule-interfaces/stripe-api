public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsAmountDetailsClient: Hashable, Sendable, JSON.Coded {
        public var error: Stripe.PaymentFlowsAmountDetailsResourceError?
        public var lineItems: Stripe.PaymentFlowsAmountDetailsClient.LineItems?
        public var tip: Stripe.PaymentFlowsAmountDetailsClientResourceTip?

        public init(
            error: Stripe.PaymentFlowsAmountDetailsResourceError? = nil,
            lineItems: Stripe.PaymentFlowsAmountDetailsClient.LineItems? = nil,
            tip: Stripe.PaymentFlowsAmountDetailsClientResourceTip? = nil
        ) {
            self.error = error
            self.lineItems = lineItems
            self.tip = tip
        }
    }
}

extension Stripe.PaymentFlowsAmountDetailsClient.LineItems.Object {
    public var description: String { rawValue }
}

extension Stripe.PaymentFlowsAmountDetailsClient.LineItems {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension Stripe.PaymentFlowsAmountDetailsClient {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItems: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.PaymentIntentAmountDetailsLineItem]
        public var hasMore: Bool
        public let object: Stripe.PaymentFlowsAmountDetailsClient.LineItems.Object
        public var url: String

        public init(data: [Stripe.PaymentIntentAmountDetailsLineItem], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.PaymentIntentAmountDetailsLineItem], hasMore: Bool, object: Stripe.PaymentFlowsAmountDetailsClient.LineItems.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}
