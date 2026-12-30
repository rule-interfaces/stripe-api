public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4
public import Stripe_Types_5
public import Stripe_Types_6

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Customer: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var id: String
        public var livemode: Bool
        public let object: Stripe.Customer.Object
        public var address: Stripe.Address?
        public var balance: Int64?
        public var businessName: String?
        public var cashBalance: Stripe.CashBalance?
        public var currency: String?
        public var customerAccount: String?
        public var defaultSource: Stripe.Customer.DefaultSource?
        public var delinquent: Bool?
        public var description: String?
        public var discount: Stripe.Discount?
        public var email: String?
        public var individualName: String?
        public var invoiceCreditBalance: [String: Int64]?
        public var invoicePrefix: String?
        public var invoiceSettings: Stripe.InvoiceSettingCustomerSetting?
        public var metadata: [String: String]?
        public var name: String?
        public var nextInvoiceSequence: Int64?
        public var phone: String?
        public var preferredLocales: [String]?
        public var shipping: Stripe.Shipping?
        public var sources: Stripe.Customer.Sources?
        public var subscriptions: Stripe.Customer.Subscriptions?
        public var tax: Stripe.CustomerTax?
        public var taxExempt: Stripe.Customer.TaxExempt?
        public var taxIds: Stripe.Customer.TaxIds?
        public var testClock: Stripe.Expandable<Stripe.TestHelpersTestClock>?

        @inline(never)
        public init(
            created: Int64,
            id: String,
            livemode: Bool,
            address: Stripe.Address? = nil,
            balance: Int64? = nil,
            businessName: String? = nil,
            cashBalance: Stripe.CashBalance? = nil,
            currency: String? = nil,
            customerAccount: String? = nil,
            defaultSource: Stripe.Customer.DefaultSource? = nil,
            delinquent: Bool? = nil,
            description: String? = nil,
            discount: Stripe.Discount? = nil,
            email: String? = nil,
            individualName: String? = nil,
            invoiceCreditBalance: [String: Int64]? = nil,
            invoicePrefix: String? = nil,
            invoiceSettings: Stripe.InvoiceSettingCustomerSetting? = nil,
            metadata: [String: String]? = nil,
            name: String? = nil,
            nextInvoiceSequence: Int64? = nil,
            phone: String? = nil,
            preferredLocales: [String]? = nil,
            shipping: Stripe.Shipping? = nil,
            sources: Stripe.Customer.Sources? = nil,
            subscriptions: Stripe.Customer.Subscriptions? = nil,
            tax: Stripe.CustomerTax? = nil,
            taxExempt: Stripe.Customer.TaxExempt? = nil,
            taxIds: Stripe.Customer.TaxIds? = nil,
            testClock: Stripe.Expandable<Stripe.TestHelpersTestClock>? = nil
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.address = address
            self.balance = balance
            self.businessName = businessName
            self.cashBalance = cashBalance
            self.currency = currency
            self.customerAccount = customerAccount
            self.defaultSource = defaultSource
            self.delinquent = delinquent
            self.description = description
            self.discount = discount
            self.email = email
            self.individualName = individualName
            self.invoiceCreditBalance = invoiceCreditBalance
            self.invoicePrefix = invoicePrefix
            self.invoiceSettings = invoiceSettings
            self.metadata = metadata
            self.name = name
            self.nextInvoiceSequence = nextInvoiceSequence
            self.phone = phone
            self.preferredLocales = preferredLocales
            self.shipping = shipping
            self.sources = sources
            self.subscriptions = subscriptions
            self.tax = tax
            self.taxExempt = taxExempt
            self.taxIds = taxIds
            self.testClock = testClock
            self.object = .customer
        }

        private init(
            created: Int64,
            id: String,
            livemode: Bool,
            object: Stripe.Customer.Object,
            address: Stripe.Address?,
            balance: Int64?,
            businessName: String?,
            cashBalance: Stripe.CashBalance?,
            currency: String?,
            customerAccount: String?,
            defaultSource: Stripe.Customer.DefaultSource?,
            delinquent: Bool?,
            description: String?,
            discount: Stripe.Discount?,
            email: String?,
            individualName: String?,
            invoiceCreditBalance: [String: Int64]?,
            invoicePrefix: String?,
            invoiceSettings: Stripe.InvoiceSettingCustomerSetting?,
            metadata: [String: String]?,
            name: String?,
            nextInvoiceSequence: Int64?,
            phone: String?,
            preferredLocales: [String]?,
            shipping: Stripe.Shipping?,
            sources: Stripe.Customer.Sources?,
            subscriptions: Stripe.Customer.Subscriptions?,
            tax: Stripe.CustomerTax?,
            taxExempt: Stripe.Customer.TaxExempt?,
            taxIds: Stripe.Customer.TaxIds?,
            testClock: Stripe.Expandable<Stripe.TestHelpersTestClock>?
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.object = object
            self.address = address
            self.balance = balance
            self.businessName = businessName
            self.cashBalance = cashBalance
            self.currency = currency
            self.customerAccount = customerAccount
            self.defaultSource = defaultSource
            self.delinquent = delinquent
            self.description = description
            self.discount = discount
            self.email = email
            self.individualName = individualName
            self.invoiceCreditBalance = invoiceCreditBalance
            self.invoicePrefix = invoicePrefix
            self.invoiceSettings = invoiceSettings
            self.metadata = metadata
            self.name = name
            self.nextInvoiceSequence = nextInvoiceSequence
            self.phone = phone
            self.preferredLocales = preferredLocales
            self.shipping = shipping
            self.sources = sources
            self.subscriptions = subscriptions
            self.tax = tax
            self.taxExempt = taxExempt
            self.taxIds = taxIds
            self.testClock = testClock
        }
    }
}

extension Stripe.Customer.DefaultSource {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["object"] == .string("source") { return .source(try Stripe.Source.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("card") { return .card(try Stripe.Card.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("bank_account") { return .bankAccount(try Stripe.BankAccount.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .bankAccount(let value): try Stripe.BankAccount.coder.json(value)
                case .card(let value): try Stripe.Card.coder.json(value)
                case .source(let value): try Stripe.Source.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.Customer.Object {
    public var description: String { rawValue }
}

extension Stripe.Customer.Sources.Data {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["object"] == .string("source") { return .source(try Stripe.Source.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("card") { return .card(try Stripe.Card.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("bank_account") { return .bankAccount(try Stripe.BankAccount.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .bankAccount(let value): try Stripe.BankAccount.coder.json(value)
                case .card(let value): try Stripe.Card.coder.json(value)
                case .source(let value): try Stripe.Source.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.Customer.Sources.Object {
    public var description: String { rawValue }
}

extension Stripe.Customer.Sources {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case bankAccount(Stripe.BankAccount)
        indirect case card(Stripe.Card)
        indirect case source(Stripe.Source)
        case other(JSON)
    }
}

extension Stripe.Customer.Sources {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension Stripe.Customer.Subscriptions.Object {
    public var description: String { rawValue }
}

extension Stripe.Customer.Subscriptions {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension Stripe.Customer.TaxExempt {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exempt": .exempt
            case "none": .none
            case "reverse": .reverse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exempt: "exempt"
        case .none: "none"
        case .reverse: "reverse"
        case .other(let value): value
        }
    }
}

extension Stripe.Customer.TaxIds.Object {
    public var description: String { rawValue }
}

extension Stripe.Customer.TaxIds {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension Stripe.Customer {
    public enum DefaultSource: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case bankAccount(Stripe.BankAccount)
        indirect case card(Stripe.Card)
        indirect case source(Stripe.Source)
        case other(JSON)
    }
}

extension Stripe.Customer {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customer
    }
}

extension Stripe.Customer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sources: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.Customer.Sources.Data]
        public var hasMore: Bool
        public let object: Stripe.Customer.Sources.Object
        public var url: String

        public init(data: [Stripe.Customer.Sources.Data], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.Customer.Sources.Data], hasMore: Bool, object: Stripe.Customer.Sources.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension Stripe.Customer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subscriptions: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.Subscription]
        public var hasMore: Bool
        public let object: Stripe.Customer.Subscriptions.Object
        public var url: String

        public init(data: [Stripe.Subscription], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.Subscription], hasMore: Bool, object: Stripe.Customer.Subscriptions.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension Stripe.Customer {
    public enum TaxExempt: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exempt
        case none
        case reverse
        case other(String)
    }
}

extension Stripe.Customer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxIds: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.TaxId]
        public var hasMore: Bool
        public let object: Stripe.Customer.TaxIds.Object
        public var url: String

        public init(data: [Stripe.TaxId], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.TaxId], hasMore: Bool, object: Stripe.Customer.TaxIds.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}
