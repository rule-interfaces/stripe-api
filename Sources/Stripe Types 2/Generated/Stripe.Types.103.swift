public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeDSecureStandaloneResourceAcquirerDetails: Hashable, Sendable, JSON.Coded {
        public var acquirerBin: String?
        public var acquirerCountry: String?
        public var acquirerMerchantId: String?
        public var mcc: String?
        public var merchantName: String?
        public var requestorId: String?

        public init(acquirerBin: String? = nil, acquirerCountry: String? = nil, acquirerMerchantId: String? = nil, mcc: String? = nil, merchantName: String? = nil, requestorId: String? = nil) {
            self.acquirerBin = acquirerBin
            self.acquirerCountry = acquirerCountry
            self.acquirerMerchantId = acquirerMerchantId
            self.mcc = mcc
            self.merchantName = merchantName
            self.requestorId = requestorId
        }
    }
}
