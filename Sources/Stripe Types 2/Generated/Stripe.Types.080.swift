public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceTransactionChfCreditTransferData: Hashable, Sendable, JSON.Coded {
        public var reference: String?
        public var senderAddressCountry: String?
        public var senderAddressLine1: String?
        public var senderIban: String?
        public var senderName: String?

        public init(reference: String? = nil, senderAddressCountry: String? = nil, senderAddressLine1: String? = nil, senderIban: String? = nil, senderName: String? = nil) {
            self.reference = reference
            self.senderAddressCountry = senderAddressCountry
            self.senderAddressLine1 = senderAddressLine1
            self.senderIban = senderIban
            self.senderName = senderName
        }
    }
}
