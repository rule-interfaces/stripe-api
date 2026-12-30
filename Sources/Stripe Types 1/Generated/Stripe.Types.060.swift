public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankConnectionsResourceTransactionResourceStatusTransitions: Hashable, Sendable, JSON.Coded {
        public var postedAt: Int64?
        public var voidAt: Int64?

        public init(postedAt: Int64? = nil, voidAt: Int64? = nil) {
            self.postedAt = postedAt
            self.voidAt = voidAt
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForwardedRequestContext: Hashable, Sendable, JSON.Coded {
        public var destinationDuration: Int64
        public var destinationIpAddress: String

        public init(destinationDuration: Int64, destinationIpAddress: String) {
            self.destinationDuration = destinationDuration
            self.destinationIpAddress = destinationIpAddress
        }
    }
}
