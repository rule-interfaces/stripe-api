public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceTypeAlipay: Hashable, Sendable, JSON.Coded {
        public var dataString: String?
        public var nativeUrl: String?
        public var statementDescriptor: String?

        public init(dataString: String? = nil, nativeUrl: String? = nil, statementDescriptor: String? = nil) {
            self.dataString = dataString
            self.nativeUrl = nativeUrl
            self.statementDescriptor = statementDescriptor
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceTypeAuBecsDebit: Hashable, Sendable, JSON.Coded {
        public var bsbNumber: String?
        public var fingerprint: String?
        public var last4: String?

        public init(bsbNumber: String? = nil, fingerprint: String? = nil, last4: String? = nil) {
            self.bsbNumber = bsbNumber
            self.fingerprint = fingerprint
            self.last4 = last4
        }
    }
}
