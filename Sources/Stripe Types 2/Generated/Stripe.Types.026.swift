import Coder_Macros
public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceTypeAcssDebit: Hashable, Sendable, JSON.Coded {
        public var bankAddressCity: String?
        @Named("bank_address_line_1")
        public var bankAddressLine1: String?
        @Named("bank_address_line_2")
        public var bankAddressLine2: String?
        public var bankAddressPostalCode: String?
        public var bankName: String?
        public var category: String?
        public var country: String?
        public var fingerprint: String?
        public var last4: String?
        public var routingNumber: String?

        public init(
            bankAddressCity: String? = nil,
            bankAddressLine1: String? = nil,
            bankAddressLine2: String? = nil,
            bankAddressPostalCode: String? = nil,
            bankName: String? = nil,
            category: String? = nil,
            country: String? = nil,
            fingerprint: String? = nil,
            last4: String? = nil,
            routingNumber: String? = nil
        ) {
            self.bankAddressCity = bankAddressCity
            self.bankAddressLine1 = bankAddressLine1
            self.bankAddressLine2 = bankAddressLine2
            self.bankAddressPostalCode = bankAddressPostalCode
            self.bankName = bankName
            self.category = category
            self.country = country
            self.fingerprint = fingerprint
            self.last4 = last4
            self.routingNumber = routingNumber
        }
    }
}
