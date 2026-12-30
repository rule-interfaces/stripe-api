public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuotesResourceUpfront: Hashable, Sendable, JSON.Coded {
        public var amountSubtotal: Int64
        public var amountTotal: Int64
        public var totalDetails: Stripe.QuotesResourceTotalDetails
        public var lineItems: Stripe.QuotesResourceUpfront.LineItems?

        public init(amountSubtotal: Int64, amountTotal: Int64, totalDetails: Stripe.QuotesResourceTotalDetails, lineItems: Stripe.QuotesResourceUpfront.LineItems? = nil) {
            self.amountSubtotal = amountSubtotal
            self.amountTotal = amountTotal
            self.totalDetails = totalDetails
            self.lineItems = lineItems
        }
    }
}

extension Stripe.QuotesResourceUpfront.LineItems.Object {
    public var description: String { rawValue }
}

extension Stripe.QuotesResourceUpfront.LineItems {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension Stripe.QuotesResourceUpfront {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItems: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.Item]
        public var hasMore: Bool
        public let object: Stripe.QuotesResourceUpfront.LineItems.Object
        public var url: String

        public init(data: [Stripe.Item], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.Item], hasMore: Bool, object: Stripe.QuotesResourceUpfront.LineItems.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}
