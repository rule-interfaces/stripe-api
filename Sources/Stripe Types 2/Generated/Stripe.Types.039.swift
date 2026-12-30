public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceTypeSofort: Hashable, Sendable, JSON.Coded {
        public var bankCode: String?
        public var bankName: String?
        public var bic: String?
        public var country: String?
        public var ibanLast4: String?
        public var preferredLanguage: String?
        public var statementDescriptor: String?

        public init(
            bankCode: String? = nil,
            bankName: String? = nil,
            bic: String? = nil,
            country: String? = nil,
            ibanLast4: String? = nil,
            preferredLanguage: String? = nil,
            statementDescriptor: String? = nil
        ) {
            self.bankCode = bankCode
            self.bankName = bankName
            self.bic = bic
            self.country = country
            self.ibanLast4 = ibanLast4
            self.preferredLanguage = preferredLanguage
            self.statementDescriptor = statementDescriptor
        }
    }
}
