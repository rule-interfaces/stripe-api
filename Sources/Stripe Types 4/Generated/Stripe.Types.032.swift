public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2MoneyManagementPayoutMethodsBankAccountSpec: Hashable, Sendable, JSON.Coded {
        public var countries: [String: Stripe.V2MoneyManagementPayoutMethodsBankAccountSpec.Countries]
        public var livemode: Bool
        public let object: Stripe.V2MoneyManagementPayoutMethodsBankAccountSpec.Object

        public init(countries: [String: Stripe.V2MoneyManagementPayoutMethodsBankAccountSpec.Countries], livemode: Bool) {
            self.countries = countries
            self.livemode = livemode
            self.object = .v2MoneyManagementPayoutMethodsBankAccountSpec
        }

        private init(countries: [String: Stripe.V2MoneyManagementPayoutMethodsBankAccountSpec.Countries], livemode: Bool, object: Stripe.V2MoneyManagementPayoutMethodsBankAccountSpec.Object) {
            self.countries = countries
            self.livemode = livemode
            self.object = object
        }
    }
}

extension Stripe.V2MoneyManagementPayoutMethodsBankAccountSpec.Countries.Fields {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocalNameHuman: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var localizationKey: String

        public init(content: String, localizationKey: String) {
            self.content = content
            self.localizationKey = localizationKey
        }
    }
}

extension Stripe.V2MoneyManagementPayoutMethodsBankAccountSpec.Countries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fields: Hashable, Sendable, JSON.Coded {
        public var localName: String
        public var localNameHuman: Stripe.V2MoneyManagementPayoutMethodsBankAccountSpec.Countries.Fields.LocalNameHuman
        public var maxLength: Int64
        public var minLength: Int64
        public var placeholder: String
        public var stripeName: String
        public var validationRegex: String
        public var currencies: [String]?

        public init(
            localName: String,
            localNameHuman: Stripe.V2MoneyManagementPayoutMethodsBankAccountSpec.Countries.Fields.LocalNameHuman,
            maxLength: Int64,
            minLength: Int64,
            placeholder: String,
            stripeName: String,
            validationRegex: String,
            currencies: [String]? = nil
        ) {
            self.localName = localName
            self.localNameHuman = localNameHuman
            self.maxLength = maxLength
            self.minLength = minLength
            self.placeholder = placeholder
            self.stripeName = stripeName
            self.validationRegex = validationRegex
            self.currencies = currencies
        }
    }
}

extension Stripe.V2MoneyManagementPayoutMethodsBankAccountSpec.Object {
    public var description: String { rawValue }
}

extension Stripe.V2MoneyManagementPayoutMethodsBankAccountSpec {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Countries: Hashable, Sendable, JSON.Coded {
        public var fields: [Stripe.V2MoneyManagementPayoutMethodsBankAccountSpec.Countries.Fields]

        public init(fields: [Stripe.V2MoneyManagementPayoutMethodsBankAccountSpec.Countries.Fields]) {
            self.fields = fields
        }
    }
}

extension Stripe.V2MoneyManagementPayoutMethodsBankAccountSpec {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2MoneyManagementPayoutMethodsBankAccountSpec = "v2.money_management.payout_methods_bank_account_spec"
    }
}
