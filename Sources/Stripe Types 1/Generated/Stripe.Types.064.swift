public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceLineItemPeriod: Hashable, Sendable, JSON.Coded {
        public var end: Int64
        public var start: Int64

        public init(end: Int64, start: Int64) {
            self.end = end
            self.start = start
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicesResourceConfirmationSecret: Hashable, Sendable, JSON.Coded {
        public var clientSecret: String
        public var type: String

        public init(clientSecret: String, type: String) {
            self.clientSecret = clientSecret
            self.type = type
        }
    }
}
