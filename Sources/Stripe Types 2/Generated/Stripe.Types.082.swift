public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceTransactionPaperCheckData: Hashable, Sendable, JSON.Coded {
        public var availableAt: String?
        public var invoices: String?

        public init(availableAt: String? = nil, invoices: String? = nil) {
            self.availableAt = availableAt
            self.invoices = invoices
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceTransactionSepaCreditTransferData: Hashable, Sendable, JSON.Coded {
        public var reference: String?
        public var senderIban: String?
        public var senderName: String?

        public init(reference: String? = nil, senderIban: String? = nil, senderName: String? = nil) {
            self.reference = reference
            self.senderIban = senderIban
            self.senderName = senderName
        }
    }
}
