public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceTypeIdeal: Hashable, Sendable, JSON.Coded {
        public var bank: String?
        public var bic: String?
        public var ibanLast4: String?
        public var statementDescriptor: String?

        public init(bank: String? = nil, bic: String? = nil, ibanLast4: String? = nil, statementDescriptor: String? = nil) {
            self.bank = bank
            self.bic = bic
            self.ibanLast4 = ibanLast4
            self.statementDescriptor = statementDescriptor
        }
    }
}
