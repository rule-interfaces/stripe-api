public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceTypeAchCreditTransfer: Hashable, Sendable, JSON.Coded {
        public var accountNumber: String?
        public var bankName: String?
        public var fingerprint: String?
        public var refundAccountHolderName: String?
        public var refundAccountHolderType: String?
        public var refundRoutingNumber: String?
        public var routingNumber: String?
        public var swiftCode: String?

        public init(
            accountNumber: String? = nil,
            bankName: String? = nil,
            fingerprint: String? = nil,
            refundAccountHolderName: String? = nil,
            refundAccountHolderType: String? = nil,
            refundRoutingNumber: String? = nil,
            routingNumber: String? = nil,
            swiftCode: String? = nil
        ) {
            self.accountNumber = accountNumber
            self.bankName = bankName
            self.fingerprint = fingerprint
            self.refundAccountHolderName = refundAccountHolderName
            self.refundAccountHolderType = refundAccountHolderType
            self.refundRoutingNumber = refundRoutingNumber
            self.routingNumber = routingNumber
            self.swiftCode = swiftCode
        }
    }
}
