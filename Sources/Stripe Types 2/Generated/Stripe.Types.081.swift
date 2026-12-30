public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceTransactionGbpCreditTransferData: Hashable, Sendable, JSON.Coded {
        public var fingerprint: String?
        public var fundingMethod: String?
        public var last4: String?
        public var reference: String?
        public var senderAccountNumber: String?
        public var senderName: String?
        public var senderSortCode: String?

        public init(
            fingerprint: String? = nil,
            fundingMethod: String? = nil,
            last4: String? = nil,
            reference: String? = nil,
            senderAccountNumber: String? = nil,
            senderName: String? = nil,
            senderSortCode: String? = nil
        ) {
            self.fingerprint = fingerprint
            self.fundingMethod = fundingMethod
            self.last4 = last4
            self.reference = reference
            self.senderAccountNumber = senderAccountNumber
            self.senderName = senderName
            self.senderSortCode = senderSortCode
        }
    }
}
