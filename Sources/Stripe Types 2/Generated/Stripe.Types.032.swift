public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceTypeGiropay: Hashable, Sendable, JSON.Coded {
        public var bankCode: String?
        public var bankName: String?
        public var bic: String?
        public var statementDescriptor: String?

        public init(bankCode: String? = nil, bankName: String? = nil, bic: String? = nil, statementDescriptor: String? = nil) {
            self.bankCode = bankCode
            self.bankName = bankName
            self.bic = bic
            self.statementDescriptor = statementDescriptor
        }
    }
}
