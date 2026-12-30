public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CountrySpec: Hashable, Sendable, JSON.Coded {
        public var defaultCurrency: String
        public var id: String
        public let object: Stripe.CountrySpec.Object
        public var supportedBankAccountCurrencies: [String: [String]]
        public var supportedPaymentCurrencies: [String]
        public var supportedPaymentMethods: [String]
        public var supportedTransferCountries: [String]
        public var verificationFields: Stripe.CountrySpecVerificationFields

        public init(
            defaultCurrency: String,
            id: String,
            supportedBankAccountCurrencies: [String: [String]],
            supportedPaymentCurrencies: [String],
            supportedPaymentMethods: [String],
            supportedTransferCountries: [String],
            verificationFields: Stripe.CountrySpecVerificationFields
        ) {
            self.defaultCurrency = defaultCurrency
            self.id = id
            self.supportedBankAccountCurrencies = supportedBankAccountCurrencies
            self.supportedPaymentCurrencies = supportedPaymentCurrencies
            self.supportedPaymentMethods = supportedPaymentMethods
            self.supportedTransferCountries = supportedTransferCountries
            self.verificationFields = verificationFields
            self.object = .countrySpec
        }

        private init(
            defaultCurrency: String,
            id: String,
            object: Stripe.CountrySpec.Object,
            supportedBankAccountCurrencies: [String: [String]],
            supportedPaymentCurrencies: [String],
            supportedPaymentMethods: [String],
            supportedTransferCountries: [String],
            verificationFields: Stripe.CountrySpecVerificationFields
        ) {
            self.defaultCurrency = defaultCurrency
            self.id = id
            self.object = object
            self.supportedBankAccountCurrencies = supportedBankAccountCurrencies
            self.supportedPaymentCurrencies = supportedPaymentCurrencies
            self.supportedPaymentMethods = supportedPaymentMethods
            self.supportedTransferCountries = supportedTransferCountries
            self.verificationFields = verificationFields
        }
    }
}

extension Stripe.CountrySpec.Object {
    public var description: String { rawValue }
}

extension Stripe.CountrySpec {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case countrySpec = "country_spec"
    }
}
