public import Coder
import Coder_Macros
public import Form
import Form_ISO_4217
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import ISO_4217
public import Interface
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_4
public import Stripe_Types_6
public import Stripe_Types_7

extension StripeContracts3.Customers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sources: Sources.Interface, Sendable {
        public protocol Interface {
            func list(customer: String, _ query: StripeContracts3.Customers.Sources.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts3.Customers.Sources.Reply.List
            func create(
                customer: String,
                _ headers: StripeContracts3.Customers.Sources.Request.CreateHeaders,
                _ request: StripeContracts3.Customers.Sources.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.PaymentSource
            func get(customer: String, id: String, _ query: StripeContracts3.Customers.Sources.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.PaymentSource
            func update(
                customer: String,
                id: String,
                _ headers: StripeContracts3.Customers.Sources.Request.UpdateHeaders,
                _ request: StripeContracts3.Customers.Sources.Request.Update
            ) async throws(Stripe.Failure) -> StripeContracts3.Customers.Sources.Reply.Update
            func delete(customer: String, id: String, _ request: StripeContracts3.Customers.Sources.Request.Delete) async throws(Stripe.Failure) -> StripeContracts3.Customers.Sources.Reply.Delete
            func verify(
                customer: String,
                id: String,
                _ headers: StripeContracts3.Customers.Sources.Request.VerifyHeaders,
                _ request: StripeContracts3.Customers.Sources.Request.Verify
            ) async throws(Stripe.Failure) -> Stripe.BankAccount
        }
    }
}

extension StripeContracts3.Customers.Sources: HTTP.Interface {}

extension StripeContracts3.Customers.Sources.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/customers"
        \.customer
        "sources"
        HTTP.Query.form(StripeContracts3.Customers.Sources.Request.ListQuery.self)
    }
}

extension StripeContracts3.Customers.Sources.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/customers"
        \.customer
        "sources"
        HTTP.Header.record(StripeContracts3.Customers.Sources.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts3.Customers.Sources.Request.Create.self)
    }
}

extension StripeContracts3.Customers.Sources.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/customers"
        \.customer
        "sources"
        \.id
        HTTP.Query.form(StripeContracts3.Customers.Sources.Request.GetQuery.self)
    }
}

extension StripeContracts3.Customers.Sources.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/customers"
        \.customer
        "sources"
        \.id
        HTTP.Header.record(StripeContracts3.Customers.Sources.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts3.Customers.Sources.Request.Update.self)
    }
}

extension StripeContracts3.Customers.Sources.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/customers"
        \.customer
        "sources"
        \.id
        HTTP.Body.form(StripeContracts3.Customers.Sources.Request.Delete.self)
    }
}

extension StripeContracts3.Customers.Sources.Verify: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/customers"
        \.customer
        "sources"
        \.id
        "verify"
        HTTP.Header.record(StripeContracts3.Customers.Sources.Request.VerifyHeaders.self)
        HTTP.Body.form(StripeContracts3.Customers.Sources.Request.Verify.self)
    }
}

extension StripeContracts3.Customers.Sources {
    public enum Request {}
}

extension StripeContracts3.Customers.Sources.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var object: String?
        public var startingAfter: String?

        public init(endingBefore: String? = nil, expand: [String]? = nil, limit: Int64? = nil, object: String? = nil, startingAfter: String? = nil) {
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.object = object
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts3.Customers.Sources.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Customers.Sources.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var alipayAccount: String?
        public var bankAccount: StripeContracts3.Customers.Sources.Request.Create.BankAccount?
        public var card: StripeContracts3.Customers.Sources.Request.Create.Card?
        public var expand: [String]?
        public var metadata: [String: String]?
        public var source: String?

        public init(
            alipayAccount: String? = nil,
            bankAccount: StripeContracts3.Customers.Sources.Request.Create.BankAccount? = nil,
            card: StripeContracts3.Customers.Sources.Request.Create.Card? = nil,
            expand: [String]? = nil,
            metadata: [String: String]? = nil,
            source: String? = nil
        ) {
            self.alipayAccount = alipayAccount
            self.bankAccount = bankAccount
            self.card = card
            self.expand = expand
            self.metadata = metadata
            self.source = source
        }
    }
}

extension StripeContracts3.Customers.Sources.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts3.Customers.Sources.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Customers.Sources.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var accountHolderName: String?
        public var accountHolderType: StripeContracts3.Customers.Sources.Request.Update.AccountHolderType?
        public var addressCity: String?
        public var addressCountry: String?
        public var addressLine1: String?
        public var addressLine2: String?
        public var addressState: String?
        public var addressZip: String?
        public var expMonth: String?
        public var expYear: String?
        public var expand: [String]?
        public var metadata: Stripe.Change<[String: String]>?
        public var name: String?
        public var owner: StripeContracts3.Customers.Sources.Request.Update.Owner?

        public init(
            accountHolderName: String? = nil,
            accountHolderType: StripeContracts3.Customers.Sources.Request.Update.AccountHolderType? = nil,
            addressCity: String? = nil,
            addressCountry: String? = nil,
            addressLine1: String? = nil,
            addressLine2: String? = nil,
            addressState: String? = nil,
            addressZip: String? = nil,
            expMonth: String? = nil,
            expYear: String? = nil,
            expand: [String]? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            name: String? = nil,
            owner: StripeContracts3.Customers.Sources.Request.Update.Owner? = nil
        ) {
            self.accountHolderName = accountHolderName
            self.accountHolderType = accountHolderType
            self.addressCity = addressCity
            self.addressCountry = addressCountry
            self.addressLine1 = addressLine1
            self.addressLine2 = addressLine2
            self.addressState = addressState
            self.addressZip = addressZip
            self.expMonth = expMonth
            self.expYear = expYear
            self.expand = expand
            self.metadata = metadata
            self.name = name
            self.owner = owner
        }
    }
}

extension StripeContracts3.Customers.Sources.Request {
    @Form(keys: .snake)
    public struct Delete: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts3.Customers.Sources.Request {
    public struct VerifyHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Customers.Sources.Request {
    @Form(keys: .snake)
    public struct Verify: Hashable, Sendable, Form.Coded {
        public var amounts: [Int64]?
        public var expand: [String]?

        public init(amounts: [Int64]? = nil, expand: [String]? = nil) {
            self.amounts = amounts
            self.expand = expand
        }
    }
}

extension StripeContracts3.Customers.Sources {
    public enum Reply {}
}

extension StripeContracts3.Customers.Sources.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [StripeContracts3.Customers.Sources.Reply.List.Data]
        public var hasMore: Bool
        public let object: StripeContracts3.Customers.Sources.Reply.List.Object
        public var url: String

        public init(data: [StripeContracts3.Customers.Sources.Reply.List.Data], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [StripeContracts3.Customers.Sources.Reply.List.Data], hasMore: Bool, object: StripeContracts3.Customers.Sources.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts3.Customers.Sources.Reply {
    public enum Update: Hashable, Sendable, JSON.Coded {
        indirect case card(Stripe.Card)
        indirect case bankAccount(Stripe.BankAccount)
        indirect case source(Stripe.Source)
        case other(JSON)
    }
}

extension StripeContracts3.Customers.Sources.Reply {
    public enum Delete: Hashable, Sendable, JSON.Coded {
        indirect case paymentSource(Stripe.PaymentSource)
        indirect case deletedPaymentSource(Stripe.DeletedPaymentSource)
        case other(JSON)
    }
}

extension StripeContracts3.Customers.Sources.Reply.List.Data {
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

extension StripeContracts3.Customers.Sources.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts3.Customers.Sources.Reply.List {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case bankAccount(Stripe.BankAccount)
        indirect case card(Stripe.Card)
        indirect case source(Stripe.Source)
        case other(JSON)
    }
}

extension StripeContracts3.Customers.Sources.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts3.Customers.Sources.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.Customers.Sources.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Customers.Sources.Request.Create.BankAccount.CustomerPaymentSourceBankAccount.AccountHolderType {
    public var description: String { rawValue }
}

extension StripeContracts3.Customers.Sources.Request.Create.BankAccount.CustomerPaymentSourceBankAccount {
    public enum AccountHolderType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case company
        case individual
    }
}

extension StripeContracts3.Customers.Sources.Request.Create.BankAccount {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts3.Customers.Sources.Request.Create.BankAccount.CustomerPaymentSourceBankAccount.fields, node) {
                    return .customerPaymentSourceBankAccount(value)
                }
                if let value = Stripe.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .customerPaymentSourceBankAccount(let value):
                    try StripeContracts3.Customers.Sources.Request.Create.BankAccount.CustomerPaymentSourceBankAccount.fields.serialize(value, into: &node)

                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts3.Customers.Sources.Request.Create.BankAccount {
    @Form(keys: .snake)
    public struct CustomerPaymentSourceBankAccount: Hashable, Sendable, Form.Coded {
        public var accountNumber: String
        public var country: String
        public var accountHolderName: String?
        public var accountHolderType: StripeContracts3.Customers.Sources.Request.Create.BankAccount.CustomerPaymentSourceBankAccount.AccountHolderType?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var object: String?
        public var routingNumber: String?

        public init(
            accountNumber: String,
            country: String,
            accountHolderName: String? = nil,
            accountHolderType: StripeContracts3.Customers.Sources.Request.Create.BankAccount.CustomerPaymentSourceBankAccount.AccountHolderType? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            object: String? = nil,
            routingNumber: String? = nil
        ) {
            self.accountNumber = accountNumber
            self.country = country
            self.accountHolderName = accountHolderName
            self.accountHolderType = accountHolderType
            self.currency = currency
            self.object = object
            self.routingNumber = routingNumber
        }
    }
}

extension StripeContracts3.Customers.Sources.Request.Create.Card.CustomerPaymentSourceCard {
    @Form(keys: .snake)
    public struct NetworkToken: Hashable, Sendable, Form.Coded {
        public var number: String?

        public init(number: String? = nil) {
            self.number = number
        }
    }
}

extension StripeContracts3.Customers.Sources.Request.Create.Card {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts3.Customers.Sources.Request.Create.Card.CustomerPaymentSourceCard.fields, node) { return .customerPaymentSourceCard(value) }
                if let value = Stripe.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .customerPaymentSourceCard(let value): try StripeContracts3.Customers.Sources.Request.Create.Card.CustomerPaymentSourceCard.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts3.Customers.Sources.Request.Create.Card {
    @Form(keys: .snake)
    public struct CustomerPaymentSourceCard: Hashable, Sendable, Form.Coded {
        public var expMonth: Int64
        public var expYear: Int64
        public var number: String
        public var addressCity: String?
        public var addressCountry: String?
        public var addressLine1: String?
        public var addressLine2: String?
        public var addressState: String?
        public var addressZip: String?
        public var cvc: String?
        public var encrypted: String?
        public var metadata: [String: String]?
        public var name: String?
        public var networkToken: StripeContracts3.Customers.Sources.Request.Create.Card.CustomerPaymentSourceCard.NetworkToken?
        public var object: String?
        public var swipeData: String?

        public init(
            expMonth: Int64,
            expYear: Int64,
            number: String,
            addressCity: String? = nil,
            addressCountry: String? = nil,
            addressLine1: String? = nil,
            addressLine2: String? = nil,
            addressState: String? = nil,
            addressZip: String? = nil,
            cvc: String? = nil,
            encrypted: String? = nil,
            metadata: [String: String]? = nil,
            name: String? = nil,
            networkToken: StripeContracts3.Customers.Sources.Request.Create.Card.CustomerPaymentSourceCard.NetworkToken? = nil,
            object: String? = nil,
            swipeData: String? = nil
        ) {
            self.expMonth = expMonth
            self.expYear = expYear
            self.number = number
            self.addressCity = addressCity
            self.addressCountry = addressCountry
            self.addressLine1 = addressLine1
            self.addressLine2 = addressLine2
            self.addressState = addressState
            self.addressZip = addressZip
            self.cvc = cvc
            self.encrypted = encrypted
            self.metadata = metadata
            self.name = name
            self.networkToken = networkToken
            self.object = object
            self.swipeData = swipeData
        }
    }
}

extension StripeContracts3.Customers.Sources.Request.Create {
    public indirect enum BankAccount: Hashable, Sendable, Form.Coded {
        case customerPaymentSourceBankAccount(StripeContracts3.Customers.Sources.Request.Create.BankAccount.CustomerPaymentSourceBankAccount)
        case text(String)
    }
}

extension StripeContracts3.Customers.Sources.Request.Create {
    public indirect enum Card: Hashable, Sendable, Form.Coded {
        case customerPaymentSourceCard(StripeContracts3.Customers.Sources.Request.Create.Card.CustomerPaymentSourceCard)
        case text(String)
    }
}

extension StripeContracts3.Customers.Sources.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.Customers.Sources.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Customers.Sources.Request.Update.AccountHolderType {
    public var description: String { rawValue }
}

extension StripeContracts3.Customers.Sources.Request.Update.Owner {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts3.Customers.Sources.Request.Update {
    public enum AccountHolderType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case company
        case individual
    }
}

extension StripeContracts3.Customers.Sources.Request.Update {
    @Form(keys: .snake)
    public struct Owner: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts3.Customers.Sources.Request.Update.Owner.Address?
        public var email: String?
        public var name: String?
        public var phone: String?

        public init(address: StripeContracts3.Customers.Sources.Request.Update.Owner.Address? = nil, email: String? = nil, name: String? = nil, phone: String? = nil) {
            self.address = address
            self.email = email
            self.name = name
            self.phone = phone
        }
    }
}

extension StripeContracts3.Customers.Sources.Reply.Update {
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
                case .card(let value): try Stripe.Card.coder.json(value)
                case .bankAccount(let value): try Stripe.BankAccount.coder.json(value)
                case .source(let value): try Stripe.Source.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension StripeContracts3.Customers.Sources.Reply.Delete {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentSource(try Stripe.PaymentSource.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .deletedPaymentSource(try Stripe.DeletedPaymentSource.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentSource(let value): try Stripe.PaymentSource.coder.json(value)
                case .deletedPaymentSource(let value): try Stripe.DeletedPaymentSource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension StripeContracts3.Customers.Sources.Request.VerifyHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.Customers.Sources.Request.VerifyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
