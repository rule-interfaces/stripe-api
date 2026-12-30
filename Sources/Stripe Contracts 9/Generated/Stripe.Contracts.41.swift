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

extension StripeContracts9.Treasury {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OutboundPayments: OutboundPayments.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts9.Treasury.OutboundPayments.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts9.Treasury.OutboundPayments.Reply.List
            func create(
                _ headers: StripeContracts9.Treasury.OutboundPayments.Request.CreateHeaders,
                _ request: StripeContracts9.Treasury.OutboundPayments.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.TreasuryOutboundPayment
            func get(id: String, _ query: StripeContracts9.Treasury.OutboundPayments.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.TreasuryOutboundPayment
            func cancel(
                id: String,
                _ headers: StripeContracts9.Treasury.OutboundPayments.Request.CancelHeaders,
                _ request: StripeContracts9.Treasury.OutboundPayments.Request.Cancel
            ) async throws(Stripe.Failure) -> Stripe.TreasuryOutboundPayment
        }
    }
}

extension StripeContracts9.Treasury.OutboundPayments: HTTP.Interface {}

extension StripeContracts9.Treasury.OutboundPayments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/treasury/outbound_payments"
        HTTP.Query.form(StripeContracts9.Treasury.OutboundPayments.Request.ListQuery.self)
    }
}

extension StripeContracts9.Treasury.OutboundPayments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/treasury/outbound_payments"
        HTTP.Header.record(StripeContracts9.Treasury.OutboundPayments.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts9.Treasury.OutboundPayments.Request.Create.self)
    }
}

extension StripeContracts9.Treasury.OutboundPayments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/treasury/outbound_payments"
        \.id
        HTTP.Query.form(StripeContracts9.Treasury.OutboundPayments.Request.GetQuery.self)
    }
}

extension StripeContracts9.Treasury.OutboundPayments.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/treasury/outbound_payments"
        \.id
        "cancel"
        HTTP.Header.record(StripeContracts9.Treasury.OutboundPayments.Request.CancelHeaders.self)
        HTTP.Body.form(StripeContracts9.Treasury.OutboundPayments.Request.Cancel.self)
    }
}

extension StripeContracts9.Treasury.OutboundPayments {
    public enum Request {}
}

extension StripeContracts9.Treasury.OutboundPayments.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var financialAccount: String
        public var created: StripeContracts9.Treasury.OutboundPayments.Request.ListQuery.Created?
        public var customer: String?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?
        public var status: StripeContracts9.Treasury.OutboundPayments.Request.ListQuery.Status?

        public init(
            financialAccount: String,
            created: StripeContracts9.Treasury.OutboundPayments.Request.ListQuery.Created? = nil,
            customer: String? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil,
            status: StripeContracts9.Treasury.OutboundPayments.Request.ListQuery.Status? = nil
        ) {
            self.financialAccount = financialAccount
            self.created = created
            self.customer = customer
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.status = status
        }
    }
}

extension StripeContracts9.Treasury.OutboundPayments.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Treasury.OutboundPayments.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var financialAccount: String
        public var customer: String?
        public var description: String?
        public var destinationPaymentMethod: String?
        public var destinationPaymentMethodData: StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodData?
        public var destinationPaymentMethodOptions: StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodOptions?
        public var endUserDetails: StripeContracts9.Treasury.OutboundPayments.Request.Create.EndUserDetails?
        public var expand: [String]?
        public var metadata: [String: String]?
        public var statementDescriptor: String?

        public init(
            amount: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            financialAccount: String,
            customer: String? = nil,
            description: String? = nil,
            destinationPaymentMethod: String? = nil,
            destinationPaymentMethodData: StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodData? = nil,
            destinationPaymentMethodOptions: StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodOptions? = nil,
            endUserDetails: StripeContracts9.Treasury.OutboundPayments.Request.Create.EndUserDetails? = nil,
            expand: [String]? = nil,
            metadata: [String: String]? = nil,
            statementDescriptor: String? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.financialAccount = financialAccount
            self.customer = customer
            self.description = description
            self.destinationPaymentMethod = destinationPaymentMethod
            self.destinationPaymentMethodData = destinationPaymentMethodData
            self.destinationPaymentMethodOptions = destinationPaymentMethodOptions
            self.endUserDetails = endUserDetails
            self.expand = expand
            self.metadata = metadata
            self.statementDescriptor = statementDescriptor
        }
    }
}

extension StripeContracts9.Treasury.OutboundPayments.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts9.Treasury.OutboundPayments.Request {
    public struct CancelHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Treasury.OutboundPayments.Request {
    @Form(keys: .snake)
    public struct Cancel: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts9.Treasury.OutboundPayments {
    public enum Reply {}
}

extension StripeContracts9.Treasury.OutboundPayments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.TreasuryOutboundPayment]
        public var hasMore: Bool
        public let object: StripeContracts9.Treasury.OutboundPayments.Reply.List.Object
        public var url: String

        public init(data: [Stripe.TreasuryOutboundPayment], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.TreasuryOutboundPayment], hasMore: Bool, object: StripeContracts9.Treasury.OutboundPayments.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts9.Treasury.OutboundPayments.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts9.Treasury.OutboundPayments.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts9.Treasury.OutboundPayments.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts9.Treasury.OutboundPayments.Request.ListQuery.Created {
    @Form(keys: .snake)
    public struct RangeQuerySpecs: Hashable, Sendable, Form.Coded {
        public var gt: Int64?
        public var gte: Int64?
        public var lt: Int64?
        public var lte: Int64?

        public init(gt: Int64? = nil, gte: Int64? = nil, lt: Int64? = nil, lte: Int64? = nil) {
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
        }
    }
}

extension StripeContracts9.Treasury.OutboundPayments.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.OutboundPayments.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts9.Treasury.OutboundPayments.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts9.Treasury.OutboundPayments.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case canceled
        case failed
        case posted
        case processing
        case returned
    }
}

extension StripeContracts9.Treasury.OutboundPayments.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.OutboundPayments.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts9.Treasury.OutboundPayments.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.Treasury.OutboundPayments.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodData.BillingDetails {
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

extension StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodData.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodData.UsBankAccount.AccountHolderType {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodData.UsBankAccount.AccountType {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodData.UsBankAccount {
    public enum AccountHolderType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case company
        case individual
    }
}

extension StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodData.UsBankAccount {
    public enum AccountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checking
        case savings
    }
}

extension StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodData {
    @Form(keys: .snake)
    public struct BillingDetails: Hashable, Sendable, Form.Coded {
        public var address: Stripe.Change<StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodData.BillingDetails.Address>?
        public var email: Stripe.Change<String>?
        public var name: Stripe.Change<String>?
        public var phone: Stripe.Change<String>?

        public init(
            address: Stripe.Change<StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodData.BillingDetails.Address>? = nil,
            email: Stripe.Change<String>? = nil,
            name: Stripe.Change<String>? = nil,
            phone: Stripe.Change<String>? = nil
        ) {
            self.address = address
            self.email = email
            self.name = name
            self.phone = phone
        }
    }
}

extension StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodData {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case financialAccount = "financial_account"
        case usBankAccount = "us_bank_account"
    }
}

extension StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodData {
    @Form(keys: .snake)
    public struct UsBankAccount: Hashable, Sendable, Form.Coded {
        public var accountHolderType: StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodData.UsBankAccount.AccountHolderType?
        public var accountNumber: String?
        public var accountType: StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodData.UsBankAccount.AccountType?
        public var financialConnectionsAccount: String?
        public var routingNumber: String?
        public var token: String?

        public init(
            accountHolderType: StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodData.UsBankAccount.AccountHolderType? = nil,
            accountNumber: String? = nil,
            accountType: StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodData.UsBankAccount.AccountType? = nil,
            financialConnectionsAccount: String? = nil,
            routingNumber: String? = nil,
            token: String? = nil
        ) {
            self.accountHolderType = accountHolderType
            self.accountNumber = accountNumber
            self.accountType = accountType
            self.financialConnectionsAccount = financialConnectionsAccount
            self.routingNumber = routingNumber
            self.token = token
        }
    }
}

extension StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodOptions.UsBankAccount.Network {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodOptions.UsBankAccount {
    public enum Network: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ach
        case usDomesticWire = "us_domestic_wire"
    }
}

extension StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodOptions {
    @Form(keys: .snake)
    public struct UsBankAccount: Hashable, Sendable, Form.Coded {
        public var network: StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodOptions.UsBankAccount.Network?

        public init(network: StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodOptions.UsBankAccount.Network? = nil) {
            self.network = network
        }
    }
}

extension StripeContracts9.Treasury.OutboundPayments.Request.Create {
    @Form(keys: .snake)
    public struct DestinationPaymentMethodData: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodData.TypeValue
        public var billingDetails: StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodData.BillingDetails?
        public var financialAccount: String?
        public var metadata: [String: String]?
        public var usBankAccount: StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodData.UsBankAccount?

        public init(
            type: StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodData.TypeValue,
            billingDetails: StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodData.BillingDetails? = nil,
            financialAccount: String? = nil,
            metadata: [String: String]? = nil,
            usBankAccount: StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodData.UsBankAccount? = nil
        ) {
            self.type = type
            self.billingDetails = billingDetails
            self.financialAccount = financialAccount
            self.metadata = metadata
            self.usBankAccount = usBankAccount
        }
    }
}

extension StripeContracts9.Treasury.OutboundPayments.Request.Create {
    @Form(keys: .snake)
    public struct DestinationPaymentMethodOptions: Hashable, Sendable, Form.Coded {
        public var usBankAccount: Stripe.Change<StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodOptions.UsBankAccount>?

        public init(usBankAccount: Stripe.Change<StripeContracts9.Treasury.OutboundPayments.Request.Create.DestinationPaymentMethodOptions.UsBankAccount>? = nil) {
            self.usBankAccount = usBankAccount
        }
    }
}

extension StripeContracts9.Treasury.OutboundPayments.Request.Create {
    @Form(keys: .snake)
    public struct EndUserDetails: Hashable, Sendable, Form.Coded {
        public var present: Bool
        public var ipAddress: String?

        public init(present: Bool, ipAddress: String? = nil) {
            self.present = present
            self.ipAddress = ipAddress
        }
    }
}

extension StripeContracts9.Treasury.OutboundPayments.Request.CancelHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.Treasury.OutboundPayments.Request.CancelHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
