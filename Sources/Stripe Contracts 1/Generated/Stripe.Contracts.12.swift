public import Coder
import Coder_Macros
public import Decimal
public import Form
import Form_Decimal
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_3

extension StripeContracts1.V2.Core {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            var personTokens: StripeContracts1.V2.Core.Accounts.PersonTokens { get }
            var persons: StripeContracts1.V2.Core.Accounts.Persons { get }
            func list(_ query: StripeContracts1.V2.Core.Accounts.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts1.V2.Core.Accounts.Reply.List
            func create(
                _ headers: StripeContracts1.V2.Core.Accounts.Request.CreateHeaders,
                _ request: StripeContracts1.V2.Core.Accounts.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.V2CoreAccount
            func get(accountId: String, _ query: StripeContracts1.V2.Core.Accounts.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.V2CoreAccount
            func update(
                accountId: String,
                _ headers: StripeContracts1.V2.Core.Accounts.Request.UpdateHeaders,
                _ request: StripeContracts1.V2.Core.Accounts.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.V2CoreAccount
            func close(
                accountId: String,
                _ headers: StripeContracts1.V2.Core.Accounts.Request.CloseHeaders,
                _ request: StripeContracts1.V2.Core.Accounts.Request.Close
            ) async throws(Stripe.Failure) -> Stripe.V2CoreAccount
            func reject(
                accountId: String,
                _ headers: StripeContracts1.V2.Core.Accounts.Request.RejectHeaders,
                _ request: StripeContracts1.V2.Core.Accounts.Request.Reject
            ) async throws(Stripe.Failure) -> Stripe.V2CoreAccount
            func unreject(
                accountId: String,
                _ headers: StripeContracts1.V2.Core.Accounts.Request.UnrejectHeaders,
                _ request: StripeContracts1.V2.Core.Accounts.Request.Unreject
            ) async throws(Stripe.Failure) -> Stripe.V2CoreAccount
        }
    }
}

extension StripeContracts1.V2.Core.Accounts: HTTP.Interface {}

extension StripeContracts1.V2.Core.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/core/accounts"
        HTTP.Query.form(StripeContracts1.V2.Core.Accounts.Request.ListQuery.self)
    }
}

extension StripeContracts1.V2.Core.Accounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/core/accounts"
        HTTP.Header.record(StripeContracts1.V2.Core.Accounts.Request.CreateHeaders.self)
        HTTP.Body.json(StripeContracts1.V2.Core.Accounts.Request.Create.self)
    }
}

extension StripeContracts1.V2.Core.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/core/accounts"
        \.accountId
        HTTP.Query.form(StripeContracts1.V2.Core.Accounts.Request.GetQuery.self)
    }
}

extension StripeContracts1.V2.Core.Accounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/core/accounts"
        \.accountId
        HTTP.Header.record(StripeContracts1.V2.Core.Accounts.Request.UpdateHeaders.self)
        HTTP.Body.json(StripeContracts1.V2.Core.Accounts.Request.Update.self)
    }
}

extension StripeContracts1.V2.Core.Accounts.Close: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/core/accounts"
        \.accountId
        "close"
        HTTP.Header.record(StripeContracts1.V2.Core.Accounts.Request.CloseHeaders.self)
        HTTP.Body.json(StripeContracts1.V2.Core.Accounts.Request.Close.self)
    }
}

extension StripeContracts1.V2.Core.Accounts.Reject: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/core/accounts"
        \.accountId
        "reject"
        HTTP.Header.record(StripeContracts1.V2.Core.Accounts.Request.RejectHeaders.self)
        HTTP.Body.json(StripeContracts1.V2.Core.Accounts.Request.Reject.self)
    }
}

extension StripeContracts1.V2.Core.Accounts.Unreject: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/core/accounts"
        \.accountId
        "unreject"
        HTTP.Header.record(StripeContracts1.V2.Core.Accounts.Request.UnrejectHeaders.self)
        HTTP.Body.json(StripeContracts1.V2.Core.Accounts.Request.Unreject.self)
    }
}

extension StripeContracts1.V2.Core.Accounts {
    public enum Request {}
}

extension StripeContracts1.V2.Core.Accounts.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var appliedConfigurations: [StripeContracts1.V2.Core.Accounts.Request.ListQuery.AppliedConfigurations]?
        public var closed: Bool?
        public var limit: Int64?
        public var page: String?

        public init(appliedConfigurations: [StripeContracts1.V2.Core.Accounts.Request.ListQuery.AppliedConfigurations]? = nil, closed: Bool? = nil, limit: Int64? = nil, page: String? = nil) {
            self.appliedConfigurations = appliedConfigurations
            self.closed = closed
            self.limit = limit
            self.page = page
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var accountToken: String?
        public var configuration: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration?
        public var contactEmail: String?
        public var contactPhone: String?
        public var dashboard: StripeContracts1.V2.Core.Accounts.Request.Create.Dashboard?
        public var defaults: StripeContracts1.V2.Core.Accounts.Request.Create.Defaults?
        public var displayName: String?
        public var identity: StripeContracts1.V2.Core.Accounts.Request.Create.Identity?
        public var include: [StripeContracts1.V2.Core.Accounts.Request.Create.Include]?
        public var metadata: [String: String]?

        @inline(never)
        public init(
            accountToken: String? = nil,
            configuration: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration? = nil,
            contactEmail: String? = nil,
            contactPhone: String? = nil,
            dashboard: StripeContracts1.V2.Core.Accounts.Request.Create.Dashboard? = nil,
            defaults: StripeContracts1.V2.Core.Accounts.Request.Create.Defaults? = nil,
            displayName: String? = nil,
            identity: StripeContracts1.V2.Core.Accounts.Request.Create.Identity? = nil,
            include: [StripeContracts1.V2.Core.Accounts.Request.Create.Include]? = nil,
            metadata: [String: String]? = nil
        ) {
            self.accountToken = accountToken
            self.configuration = configuration
            self.contactEmail = contactEmail
            self.contactPhone = contactPhone
            self.dashboard = dashboard
            self.defaults = defaults
            self.displayName = displayName
            self.identity = identity
            self.include = include
            self.metadata = metadata
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var include: [StripeContracts1.V2.Core.Accounts.Request.GetQuery.Include]?

        public init(include: [StripeContracts1.V2.Core.Accounts.Request.GetQuery.Include]? = nil) {
            self.include = include
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var accountToken: String?
        public var configuration: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration?
        public var contactEmail: String?
        public var contactPhone: String?
        public var dashboard: StripeContracts1.V2.Core.Accounts.Request.Update.Dashboard?
        public var defaults: StripeContracts1.V2.Core.Accounts.Request.Update.Defaults?
        public var displayName: String?
        public var identity: StripeContracts1.V2.Core.Accounts.Request.Update.Identity?
        public var include: [StripeContracts1.V2.Core.Accounts.Request.Update.Include]?
        public var metadata: [String: String]?

        @inline(never)
        public init(
            accountToken: String? = nil,
            configuration: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration? = nil,
            contactEmail: String? = nil,
            contactPhone: String? = nil,
            dashboard: StripeContracts1.V2.Core.Accounts.Request.Update.Dashboard? = nil,
            defaults: StripeContracts1.V2.Core.Accounts.Request.Update.Defaults? = nil,
            displayName: String? = nil,
            identity: StripeContracts1.V2.Core.Accounts.Request.Update.Identity? = nil,
            include: [StripeContracts1.V2.Core.Accounts.Request.Update.Include]? = nil,
            metadata: [String: String]? = nil
        ) {
            self.accountToken = accountToken
            self.configuration = configuration
            self.contactEmail = contactEmail
            self.contactPhone = contactPhone
            self.dashboard = dashboard
            self.defaults = defaults
            self.displayName = displayName
            self.identity = identity
            self.include = include
            self.metadata = metadata
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request {
    public struct CloseHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Close: Hashable, Sendable, JSON.Coded {
        public var appliedConfigurations: [StripeContracts1.V2.Core.Accounts.Request.Close.AppliedConfigurations]?

        public init(appliedConfigurations: [StripeContracts1.V2.Core.Accounts.Request.Close.AppliedConfigurations]? = nil) {
            self.appliedConfigurations = appliedConfigurations
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request {
    public struct RejectHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reject: Hashable, Sendable, JSON.Coded {
        public var reason: StripeContracts1.V2.Core.Accounts.Request.Reject.Reason
        public var include: [StripeContracts1.V2.Core.Accounts.Request.Reject.Include]?
        public var preserveOperations: [String]?

        public init(reason: StripeContracts1.V2.Core.Accounts.Request.Reject.Reason, include: [StripeContracts1.V2.Core.Accounts.Request.Reject.Include]? = nil, preserveOperations: [String]? = nil) {
            self.reason = reason
            self.include = include
            self.preserveOperations = preserveOperations
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request {
    public struct UnrejectHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Unreject: Hashable, Sendable, JSON.Coded {
        public var include: [StripeContracts1.V2.Core.Accounts.Request.Unreject.Include]?

        public init(include: [StripeContracts1.V2.Core.Accounts.Request.Unreject.Include]? = nil) {
            self.include = include
        }
    }
}

extension StripeContracts1.V2.Core.Accounts {
    public enum Reply {}
}

extension StripeContracts1.V2.Core.Accounts.Reply {
    @Coded(keys: .snake)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.V2CoreAccount]
        public var nextPageUrl: String?
        public var previousPageUrl: String?

        public init(data: [Stripe.V2CoreAccount], nextPageUrl: String? = nil, previousPageUrl: String? = nil) {
            self.data = data
            self.nextPageUrl = nextPageUrl
            self.previousPageUrl = previousPageUrl
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.ListQuery.AppliedConfigurations {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.ListQuery {
    public enum AppliedConfigurations: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customer
        case merchant
        case recipient
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.Core.Accounts.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer.AutomaticIndirectTax.Exempt {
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

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer.AutomaticIndirectTax {
    public enum Exempt: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exempt
        case none
        case reverse
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer.Billing.Invoice.Rendering.AmountTaxDisplay {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exclude_tax": .excludeTax
            case "include_inclusive_tax": .includeInclusiveTax
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .excludeTax: "exclude_tax"
        case .includeInclusiveTax: "include_inclusive_tax"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer.Billing.Invoice.Rendering {
    public enum AmountTaxDisplay: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case excludeTax
        case includeInclusiveTax
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer.Billing.Invoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFields: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer.Billing.Invoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rendering: Hashable, Sendable, JSON.Coded {
        public var amountTaxDisplay: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer.Billing.Invoice.Rendering.AmountTaxDisplay?
        public var template: String?

        public init(amountTaxDisplay: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer.Billing.Invoice.Rendering.AmountTaxDisplay? = nil, template: String? = nil) {
            self.amountTaxDisplay = amountTaxDisplay
            self.template = template
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer.Billing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invoice: Hashable, Sendable, JSON.Coded {
        public var customFields: [StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer.Billing.Invoice.CustomFields]?
        public var footer: String?
        public var nextSequence: Int64?
        public var prefix: String?
        public var rendering: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer.Billing.Invoice.Rendering?

        public init(
            customFields: [StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer.Billing.Invoice.CustomFields]? = nil,
            footer: String? = nil,
            nextSequence: Int64? = nil,
            prefix: String? = nil,
            rendering: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer.Billing.Invoice.Rendering? = nil
        ) {
            self.customFields = customFields
            self.footer = footer
            self.nextSequence = nextSequence
            self.prefix = prefix
            self.rendering = rendering
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomaticIndirectTax: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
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

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomaticIndirectTax: Hashable, Sendable, JSON.Coded {
        public var exempt: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer.AutomaticIndirectTax.Exempt?
        public var ipAddress: String?

        public init(exempt: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer.AutomaticIndirectTax.Exempt? = nil, ipAddress: String? = nil) {
            self.exempt = exempt
            self.ipAddress = ipAddress
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Billing: Hashable, Sendable, JSON.Coded {
        public var invoice: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer.Billing.Invoice?

        public init(invoice: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer.Billing.Invoice? = nil) {
            self.invoice = invoice
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capabilities: Hashable, Sendable, JSON.Coded {
        public var automaticIndirectTax: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer.Capabilities.AutomaticIndirectTax?

        public init(automaticIndirectTax: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer.Capabilities.AutomaticIndirectTax? = nil) {
            self.automaticIndirectTax = automaticIndirectTax
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shipping: Hashable, Sendable, JSON.Coded {
        public var address: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer.Shipping.Address?
        public var name: String?
        public var phone: String?

        public init(address: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer.Shipping.Address? = nil, name: String? = nil, phone: String? = nil) {
            self.address = address
            self.name = name
            self.phone = phone
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AchDebitPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AcssDebitPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AffirmPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AfterpayClearpayPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlmaPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmazonPayPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuBecsDebitPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BacsDebitPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BancontactPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BilliePayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlikPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlikRecurringPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoletoPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CartesBancairesPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CashappPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EpsPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FpxPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GbBankTransferPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrabpayPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdealPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JcbPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JpBankTransferPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KakaoPayPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KlarnaPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KonbiniPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KrCardPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MbWayPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MobilepayPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultibancoPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MxBankTransferPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NaverPayPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NzBankAccountBecsDebitPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OxxoPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct P24Payments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayByBankPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaycoPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaynowPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaypayPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PixPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptpayPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevolutPayPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamsungPayPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SatispayPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SepaBankTransferPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SepaDebitPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SequraPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SunbitPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SwishPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwintPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsBankTransferPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WeroPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZipPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.CardPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeclineOn: Hashable, Sendable, JSON.Coded {
        public var avsFailure: Bool?
        public var cvcFailure: Bool?

        public init(avsFailure: Bool? = nil, cvcFailure: Bool? = nil) {
            self.avsFailure = avsFailure
            self.cvcFailure = cvcFailure
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.KonbiniPayments.Support {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hours: Hashable, Sendable, JSON.Coded {
        public var endTime: String?
        public var startTime: String?

        public init(endTime: String? = nil, startTime: String? = nil) {
            self.endTime = endTime
            self.startTime = startTime
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.KonbiniPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Support: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var hours: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.KonbiniPayments.Support.Hours?
        public var phone: String?

        public init(email: String? = nil, hours: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.KonbiniPayments.Support.Hours? = nil, phone: String? = nil) {
            self.email = email
            self.hours = hours
            self.phone = phone
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.PaypayPayments.GoodsType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "digital_content": .digitalContent
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .digitalContent: "digital_content"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.PaypayPayments.Site.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accessible": .accessible
            case "in_development": .inDevelopment
            case "restricted": .restricted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accessible: "accessible"
        case .inDevelopment: "in_development"
        case .restricted: "restricted"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.PaypayPayments.Site {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InDevelopment: Hashable, Sendable, JSON.Coded {
        public var password: String?
        public var username: String?

        public init(password: String? = nil, username: String? = nil) {
            self.password = password
            self.username = username
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.PaypayPayments.Site {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Restricted: Hashable, Sendable, JSON.Coded {
        public var paymentFlowFile: String?

        public init(paymentFlowFile: String? = nil) {
            self.paymentFlowFile = paymentFlowFile
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.PaypayPayments.Site {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessible
        case inDevelopment
        case restricted
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.PaypayPayments {
    public enum GoodsType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case digitalContent
        case other
        case otherValue(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.PaypayPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Site: Hashable, Sendable, JSON.Coded {
        public var accessible: JSON?
        public var inDevelopment: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.PaypayPayments.Site.InDevelopment?
        public var restricted: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.PaypayPayments.Site.Restricted?
        public var type: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.PaypayPayments.Site.TypeValue?

        public init(
            accessible: JSON? = nil,
            inDevelopment: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.PaypayPayments.Site.InDevelopment? = nil,
            restricted: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.PaypayPayments.Site.Restricted? = nil,
            type: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.PaypayPayments.Site.TypeValue? = nil
        ) {
            self.accessible = accessible
            self.inDevelopment = inDevelopment
            self.restricted = restricted
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.ScriptStatementDescriptor {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kana: Hashable, Sendable, JSON.Coded {
        public var descriptor: String?
        public var prefix: String?

        public init(descriptor: String? = nil, prefix: String? = nil) {
            self.descriptor = descriptor
            self.prefix = prefix
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.ScriptStatementDescriptor {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kanji: Hashable, Sendable, JSON.Coded {
        public var descriptor: String?
        public var prefix: String?

        public init(descriptor: String? = nil, prefix: String? = nil) {
            self.descriptor = descriptor
            self.prefix = prefix
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Support {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        public var country: String
        public var city: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(country: String, city: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.country = country
            self.city = city
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BacsDebitPayments: Hashable, Sendable, JSON.Coded {
        public var displayName: String?

        public init(displayName: String? = nil) {
            self.displayName = displayName
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Branding: Hashable, Sendable, JSON.Coded {
        public var icon: String?
        public var logo: String?
        public var primaryColor: String?
        public var secondaryColor: String?

        public init(icon: String? = nil, logo: String? = nil, primaryColor: String? = nil, secondaryColor: String? = nil) {
            self.icon = icon
            self.logo = logo
            self.primaryColor = primaryColor
            self.secondaryColor = secondaryColor
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capabilities: Hashable, Sendable, JSON.Coded {
        public var achDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.AchDebitPayments?
        public var acssDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.AcssDebitPayments?
        public var affirmPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.AffirmPayments?
        public var afterpayClearpayPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.AfterpayClearpayPayments?
        public var almaPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.AlmaPayments?
        public var amazonPayPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.AmazonPayPayments?
        public var auBecsDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.AuBecsDebitPayments?
        public var bacsDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.BacsDebitPayments?
        public var bancontactPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.BancontactPayments?
        public var billiePayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.BilliePayments?
        public var blikPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.BlikPayments?
        public var blikRecurringPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.BlikRecurringPayments?
        public var boletoPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.BoletoPayments?
        public var cardPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.CardPayments?
        public var cartesBancairesPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.CartesBancairesPayments?
        public var cashappPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.CashappPayments?
        public var epsPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.EpsPayments?
        public var fpxPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.FpxPayments?
        public var gbBankTransferPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.GbBankTransferPayments?
        public var grabpayPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.GrabpayPayments?
        public var idealPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.IdealPayments?
        public var jcbPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.JcbPayments?
        public var jpBankTransferPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.JpBankTransferPayments?
        public var kakaoPayPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.KakaoPayPayments?
        public var klarnaPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.KlarnaPayments?
        public var konbiniPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.KonbiniPayments?
        public var krCardPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.KrCardPayments?
        public var linkPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.LinkPayments?
        public var mbWayPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.MbWayPayments?
        public var mobilepayPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.MobilepayPayments?
        public var multibancoPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.MultibancoPayments?
        public var mxBankTransferPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.MxBankTransferPayments?
        public var naverPayPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.NaverPayPayments?
        public var nzBankAccountBecsDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.NzBankAccountBecsDebitPayments?
        public var oxxoPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.OxxoPayments?
        public var p24Payments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.P24Payments?
        public var payByBankPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.PayByBankPayments?
        public var paycoPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.PaycoPayments?
        public var paynowPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.PaynowPayments?
        public var paypayPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.PaypayPayments?
        public var pixPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.PixPayments?
        public var promptpayPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.PromptpayPayments?
        public var revolutPayPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.RevolutPayPayments?
        public var samsungPayPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.SamsungPayPayments?
        public var satispayPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.SatispayPayments?
        public var sepaBankTransferPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.SepaBankTransferPayments?
        public var sepaDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.SepaDebitPayments?
        public var sequraPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.SequraPayments?
        public var sunbitPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.SunbitPayments?
        public var swishPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.SwishPayments?
        public var twintPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.TwintPayments?
        public var usBankTransferPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.UsBankTransferPayments?
        public var weroPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.WeroPayments?
        public var zipPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.ZipPayments?

        public init(
            achDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.AchDebitPayments? = nil,
            acssDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.AcssDebitPayments? = nil,
            affirmPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.AffirmPayments? = nil,
            afterpayClearpayPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.AfterpayClearpayPayments? = nil,
            almaPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.AlmaPayments? = nil,
            amazonPayPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.AmazonPayPayments? = nil,
            auBecsDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.AuBecsDebitPayments? = nil,
            bacsDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.BacsDebitPayments? = nil,
            bancontactPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.BancontactPayments? = nil,
            billiePayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.BilliePayments? = nil,
            blikPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.BlikPayments? = nil,
            blikRecurringPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.BlikRecurringPayments? = nil,
            boletoPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.BoletoPayments? = nil,
            cardPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.CardPayments? = nil,
            cartesBancairesPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.CartesBancairesPayments? = nil,
            cashappPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.CashappPayments? = nil,
            epsPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.EpsPayments? = nil,
            fpxPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.FpxPayments? = nil,
            gbBankTransferPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.GbBankTransferPayments? = nil,
            grabpayPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.GrabpayPayments? = nil,
            idealPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.IdealPayments? = nil,
            jcbPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.JcbPayments? = nil,
            jpBankTransferPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.JpBankTransferPayments? = nil,
            kakaoPayPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.KakaoPayPayments? = nil,
            klarnaPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.KlarnaPayments? = nil,
            konbiniPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.KonbiniPayments? = nil,
            krCardPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.KrCardPayments? = nil,
            linkPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.LinkPayments? = nil,
            mbWayPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.MbWayPayments? = nil,
            mobilepayPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.MobilepayPayments? = nil,
            multibancoPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.MultibancoPayments? = nil,
            mxBankTransferPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.MxBankTransferPayments? = nil,
            naverPayPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.NaverPayPayments? = nil,
            nzBankAccountBecsDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.NzBankAccountBecsDebitPayments? = nil,
            oxxoPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.OxxoPayments? = nil,
            p24Payments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.P24Payments? = nil,
            payByBankPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.PayByBankPayments? = nil,
            paycoPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.PaycoPayments? = nil,
            paynowPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.PaynowPayments? = nil,
            paypayPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.PaypayPayments? = nil,
            pixPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.PixPayments? = nil,
            promptpayPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.PromptpayPayments? = nil,
            revolutPayPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.RevolutPayPayments? = nil,
            samsungPayPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.SamsungPayPayments? = nil,
            satispayPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.SatispayPayments? = nil,
            sepaBankTransferPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.SepaBankTransferPayments? = nil,
            sepaDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.SepaDebitPayments? = nil,
            sequraPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.SequraPayments? = nil,
            sunbitPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.SunbitPayments? = nil,
            swishPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.SwishPayments? = nil,
            twintPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.TwintPayments? = nil,
            usBankTransferPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.UsBankTransferPayments? = nil,
            weroPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.WeroPayments? = nil,
            zipPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities.ZipPayments? = nil
        ) {
            self.achDebitPayments = achDebitPayments
            self.acssDebitPayments = acssDebitPayments
            self.affirmPayments = affirmPayments
            self.afterpayClearpayPayments = afterpayClearpayPayments
            self.almaPayments = almaPayments
            self.amazonPayPayments = amazonPayPayments
            self.auBecsDebitPayments = auBecsDebitPayments
            self.bacsDebitPayments = bacsDebitPayments
            self.bancontactPayments = bancontactPayments
            self.billiePayments = billiePayments
            self.blikPayments = blikPayments
            self.blikRecurringPayments = blikRecurringPayments
            self.boletoPayments = boletoPayments
            self.cardPayments = cardPayments
            self.cartesBancairesPayments = cartesBancairesPayments
            self.cashappPayments = cashappPayments
            self.epsPayments = epsPayments
            self.fpxPayments = fpxPayments
            self.gbBankTransferPayments = gbBankTransferPayments
            self.grabpayPayments = grabpayPayments
            self.idealPayments = idealPayments
            self.jcbPayments = jcbPayments
            self.jpBankTransferPayments = jpBankTransferPayments
            self.kakaoPayPayments = kakaoPayPayments
            self.klarnaPayments = klarnaPayments
            self.konbiniPayments = konbiniPayments
            self.krCardPayments = krCardPayments
            self.linkPayments = linkPayments
            self.mbWayPayments = mbWayPayments
            self.mobilepayPayments = mobilepayPayments
            self.multibancoPayments = multibancoPayments
            self.mxBankTransferPayments = mxBankTransferPayments
            self.naverPayPayments = naverPayPayments
            self.nzBankAccountBecsDebitPayments = nzBankAccountBecsDebitPayments
            self.oxxoPayments = oxxoPayments
            self.p24Payments = p24Payments
            self.payByBankPayments = payByBankPayments
            self.paycoPayments = paycoPayments
            self.paynowPayments = paynowPayments
            self.paypayPayments = paypayPayments
            self.pixPayments = pixPayments
            self.promptpayPayments = promptpayPayments
            self.revolutPayPayments = revolutPayPayments
            self.samsungPayPayments = samsungPayPayments
            self.satispayPayments = satispayPayments
            self.sepaBankTransferPayments = sepaBankTransferPayments
            self.sepaDebitPayments = sepaDebitPayments
            self.sequraPayments = sequraPayments
            self.sunbitPayments = sunbitPayments
            self.swishPayments = swishPayments
            self.twintPayments = twintPayments
            self.usBankTransferPayments = usBankTransferPayments
            self.weroPayments = weroPayments
            self.zipPayments = zipPayments
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardPayments: Hashable, Sendable, JSON.Coded {
        public var declineOn: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.CardPayments.DeclineOn?

        public init(declineOn: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.CardPayments.DeclineOn? = nil) {
            self.declineOn = declineOn
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KonbiniPayments: Hashable, Sendable, JSON.Coded {
        public var additionalMaterial: String?
        public var support: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.KonbiniPayments.Support?

        public init(additionalMaterial: String? = nil, support: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.KonbiniPayments.Support? = nil) {
            self.additionalMaterial = additionalMaterial
            self.support = support
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaypayPayments: Hashable, Sendable, JSON.Coded {
        public var additionalFiles: [String]
        public var goodsType: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.PaypayPayments.GoodsType?
        public var site: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.PaypayPayments.Site?
        public var specifiedCommercialTransactionsActUrl: String?

        public init(
            additionalFiles: [String],
            goodsType: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.PaypayPayments.GoodsType? = nil,
            site: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.PaypayPayments.Site? = nil,
            specifiedCommercialTransactionsActUrl: String? = nil
        ) {
            self.additionalFiles = additionalFiles
            self.goodsType = goodsType
            self.site = site
            self.specifiedCommercialTransactionsActUrl = specifiedCommercialTransactionsActUrl
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptStatementDescriptor: Hashable, Sendable, JSON.Coded {
        public var kana: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.ScriptStatementDescriptor.Kana?
        public var kanji: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.ScriptStatementDescriptor.Kanji?

        public init(
            kana: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.ScriptStatementDescriptor.Kana? = nil,
            kanji: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.ScriptStatementDescriptor.Kanji? = nil
        ) {
            self.kana = kana
            self.kanji = kanji
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SepaDebitPayments: Hashable, Sendable, JSON.Coded {
        public var creditorId: String?

        public init(creditorId: String? = nil) {
            self.creditorId = creditorId
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatementDescriptor: Hashable, Sendable, JSON.Coded {
        public var descriptor: String?
        public var prefix: String?

        public init(descriptor: String? = nil, prefix: String? = nil) {
            self.descriptor = descriptor
            self.prefix = prefix
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Support: Hashable, Sendable, JSON.Coded {
        public var address: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Support.Address?
        public var email: String?
        public var phone: String?
        public var url: String?

        public init(address: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Support.Address? = nil, email: String? = nil, phone: String? = nil, url: String? = nil) {
            self.address = address
            self.email = email
            self.phone = phone
            self.url = url
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.BankAccounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ach: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.BankAccounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fedwire: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.BankAccounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fps: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.BankAccounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Local: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.BankAccounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rtp: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.BankAccounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sepa: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.BankAccounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SepaInstant: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.BankAccounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SwiftValue: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.StripeBalance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StripeTransfers: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccounts: Hashable, Sendable, JSON.Coded {
        public var ach: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.BankAccounts.Ach?
        public var fedwire: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.BankAccounts.Fedwire?
        public var fps: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.BankAccounts.Fps?
        public var local: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.BankAccounts.Local?
        public var rtp: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.BankAccounts.Rtp?
        public var sepa: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.BankAccounts.Sepa?
        public var sepaInstant: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.BankAccounts.SepaInstant?
        public var swift: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.BankAccounts.SwiftValue?

        public init(
            ach: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.BankAccounts.Ach? = nil,
            fedwire: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.BankAccounts.Fedwire? = nil,
            fps: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.BankAccounts.Fps? = nil,
            local: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.BankAccounts.Local? = nil,
            rtp: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.BankAccounts.Rtp? = nil,
            sepa: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.BankAccounts.Sepa? = nil,
            sepaInstant: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.BankAccounts.SepaInstant? = nil,
            swift: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.BankAccounts.SwiftValue? = nil
        ) {
            self.ach = ach
            self.fedwire = fedwire
            self.fps = fps
            self.local = local
            self.rtp = rtp
            self.sepa = sepa
            self.sepaInstant = sepaInstant
            self.swift = swift
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cards: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StripeBalance: Hashable, Sendable, JSON.Coded {
        public var stripeTransfers: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.StripeBalance.StripeTransfers?

        public init(stripeTransfers: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.StripeBalance.StripeTransfers? = nil) {
            self.stripeTransfers = stripeTransfers
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capabilities: Hashable, Sendable, JSON.Coded {
        public var bankAccounts: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.BankAccounts?
        public var cards: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.Cards?
        public var stripeBalance: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.StripeBalance?

        public init(
            bankAccounts: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.BankAccounts? = nil,
            cards: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.Cards? = nil,
            stripeBalance: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities.StripeBalance? = nil
        ) {
            self.bankAccounts = bankAccounts
            self.cards = cards
            self.stripeBalance = stripeBalance
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Customer: Hashable, Sendable, JSON.Coded {
        public var automaticIndirectTax: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer.AutomaticIndirectTax?
        public var billing: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer.Billing?
        public var capabilities: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer.Capabilities?
        public var shipping: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer.Shipping?
        public var testClock: String?

        public init(
            automaticIndirectTax: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer.AutomaticIndirectTax? = nil,
            billing: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer.Billing? = nil,
            capabilities: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer.Capabilities? = nil,
            shipping: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer.Shipping? = nil,
            testClock: String? = nil
        ) {
            self.automaticIndirectTax = automaticIndirectTax
            self.billing = billing
            self.capabilities = capabilities
            self.shipping = shipping
            self.testClock = testClock
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Merchant: Hashable, Sendable, JSON.Coded {
        public var bacsDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.BacsDebitPayments?
        public var branding: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Branding?
        public var capabilities: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities?
        public var cardPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.CardPayments?
        public var konbiniPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.KonbiniPayments?
        public var mcc: String?
        public var paypayPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.PaypayPayments?
        public var scriptStatementDescriptor: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.ScriptStatementDescriptor?
        public var sepaDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.SepaDebitPayments?
        public var statementDescriptor: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.StatementDescriptor?
        public var support: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Support?

        @inline(never)
        public init(
            bacsDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.BacsDebitPayments? = nil,
            branding: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Branding? = nil,
            capabilities: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Capabilities? = nil,
            cardPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.CardPayments? = nil,
            konbiniPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.KonbiniPayments? = nil,
            mcc: String? = nil,
            paypayPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.PaypayPayments? = nil,
            scriptStatementDescriptor: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.ScriptStatementDescriptor? = nil,
            sepaDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.SepaDebitPayments? = nil,
            statementDescriptor: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.StatementDescriptor? = nil,
            support: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant.Support? = nil
        ) {
            self.bacsDebitPayments = bacsDebitPayments
            self.branding = branding
            self.capabilities = capabilities
            self.cardPayments = cardPayments
            self.konbiniPayments = konbiniPayments
            self.mcc = mcc
            self.paypayPayments = paypayPayments
            self.scriptStatementDescriptor = scriptStatementDescriptor
            self.sepaDebitPayments = sepaDebitPayments
            self.statementDescriptor = statementDescriptor
            self.support = support
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recipient: Hashable, Sendable, JSON.Coded {
        public var capabilities: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities?

        public init(capabilities: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient.Capabilities? = nil) {
            self.capabilities = capabilities
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Dashboard {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "express": .express
            case "full": .full
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .express: "express"
        case .full: "full"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Defaults.Locales {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ar-SA": .arSa
            case "bg": .bg
            case "bg-BG": .bgBg
            case "cs": .cs
            case "cs-CZ": .csCz
            case "da": .da
            case "da-DK": .daDk
            case "de": .de
            case "de-DE": .deDe
            case "el": .el
            case "el-GR": .elGr
            case "en": .en
            case "en-AU": .enAu
            case "en-CA": .enCa
            case "en-GB": .enGb
            case "en-IE": .enIe
            case "en-IN": .enIn
            case "en-NZ": .enNz
            case "en-SG": .enSg
            case "en-US": .enUs
            case "es": .es
            case "es-419": .es419
            case "es-ES": .esEs
            case "et": .et
            case "et-EE": .etEe
            case "fi": .fi
            case "fil": .fil
            case "fil-PH": .filPh
            case "fi-FI": .fiFi
            case "fr": .fr
            case "fr-CA": .frCa
            case "fr-FR": .frFr
            case "he-IL": .heIl
            case "hr": .hr
            case "hr-HR": .hrHr
            case "hu": .hu
            case "hu-HU": .huHu
            case "id": .id
            case "id-ID": .idId
            case "it": .it
            case "it-IT": .itIt
            case "ja": .ja
            case "ja-JP": .jaJp
            case "ko": .ko
            case "ko-KR": .koKr
            case "lt": .lt
            case "lt-LT": .ltLt
            case "lv": .lv
            case "lv-LV": .lvLv
            case "ms": .ms
            case "ms-MY": .msMy
            case "mt": .mt
            case "mt-MT": .mtMt
            case "nb": .nb
            case "nb-NO": .nbNo
            case "nl": .nl
            case "nl-NL": .nlNl
            case "pl": .pl
            case "pl-PL": .plPl
            case "pt": .pt
            case "pt-BR": .ptBr
            case "pt-PT": .ptPt
            case "ro": .ro
            case "ro-RO": .roRo
            case "ru": .ru
            case "ru-RU": .ruRu
            case "sk": .sk
            case "sk-SK": .skSk
            case "sl": .sl
            case "sl-SI": .slSi
            case "sv": .sv
            case "sv-SE": .svSe
            case "th": .th
            case "th-TH": .thTh
            case "tr": .tr
            case "tr-TR": .trTr
            case "vi": .vi
            case "vi-VN": .viVn
            case "zh": .zh
            case "zh-Hans": .zhHans
            case "zh-Hant-HK": .zhHantHk
            case "zh-Hant-TW": .zhHantTw
            case "zh-HK": .zhHk
            case "zh-TW": .zhTw
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .arSa: "ar-SA"
        case .bg: "bg"
        case .bgBg: "bg-BG"
        case .cs: "cs"
        case .csCz: "cs-CZ"
        case .da: "da"
        case .daDk: "da-DK"
        case .de: "de"
        case .deDe: "de-DE"
        case .el: "el"
        case .elGr: "el-GR"
        case .en: "en"
        case .enAu: "en-AU"
        case .enCa: "en-CA"
        case .enGb: "en-GB"
        case .enIe: "en-IE"
        case .enIn: "en-IN"
        case .enNz: "en-NZ"
        case .enSg: "en-SG"
        case .enUs: "en-US"
        case .es: "es"
        case .es419: "es-419"
        case .esEs: "es-ES"
        case .et: "et"
        case .etEe: "et-EE"
        case .fi: "fi"
        case .fil: "fil"
        case .filPh: "fil-PH"
        case .fiFi: "fi-FI"
        case .fr: "fr"
        case .frCa: "fr-CA"
        case .frFr: "fr-FR"
        case .heIl: "he-IL"
        case .hr: "hr"
        case .hrHr: "hr-HR"
        case .hu: "hu"
        case .huHu: "hu-HU"
        case .id: "id"
        case .idId: "id-ID"
        case .it: "it"
        case .itIt: "it-IT"
        case .ja: "ja"
        case .jaJp: "ja-JP"
        case .ko: "ko"
        case .koKr: "ko-KR"
        case .lt: "lt"
        case .ltLt: "lt-LT"
        case .lv: "lv"
        case .lvLv: "lv-LV"
        case .ms: "ms"
        case .msMy: "ms-MY"
        case .mt: "mt"
        case .mtMt: "mt-MT"
        case .nb: "nb"
        case .nbNo: "nb-NO"
        case .nl: "nl"
        case .nlNl: "nl-NL"
        case .pl: "pl"
        case .plPl: "pl-PL"
        case .pt: "pt"
        case .ptBr: "pt-BR"
        case .ptPt: "pt-PT"
        case .ro: "ro"
        case .roRo: "ro-RO"
        case .ru: "ru"
        case .ruRu: "ru-RU"
        case .sk: "sk"
        case .skSk: "sk-SK"
        case .sl: "sl"
        case .slSi: "sl-SI"
        case .sv: "sv"
        case .svSe: "sv-SE"
        case .th: "th"
        case .thTh: "th-TH"
        case .tr: "tr"
        case .trTr: "tr-TR"
        case .vi: "vi"
        case .viVn: "vi-VN"
        case .zh: "zh"
        case .zhHans: "zh-Hans"
        case .zhHantHk: "zh-Hant-HK"
        case .zhHantTw: "zh-Hant-TW"
        case .zhHk: "zh-HK"
        case .zhTw: "zh-TW"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Defaults.Responsibilities.FeesCollector {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "application": .application
            case "application_custom": .applicationCustom
            case "application_express": .applicationExpress
            case "stripe": .stripe
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .application: "application"
        case .applicationCustom: "application_custom"
        case .applicationExpress: "application_express"
        case .stripe: "stripe"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Defaults.Responsibilities.LossesCollector {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "application": .application
            case "stripe": .stripe
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .application: "application"
        case .stripe: "stripe"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Defaults.Responsibilities {
    public enum FeesCollector: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case application
        case applicationCustom
        case applicationExpress
        case stripe
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Defaults.Responsibilities {
    public enum LossesCollector: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case application
        case stripe
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Defaults {
    public enum Locales: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arSa
        case bg
        case bgBg
        case cs
        case csCz
        case da
        case daDk
        case de
        case deDe
        case el
        case elGr
        case en
        case enAu
        case enCa
        case enGb
        case enIe
        case enIn
        case enNz
        case enSg
        case enUs
        case es
        case es419
        case esEs
        case et
        case etEe
        case fi
        case fil
        case filPh
        case fiFi
        case fr
        case frCa
        case frFr
        case heIl
        case hr
        case hrHr
        case hu
        case huHu
        case id
        case idId
        case it
        case itIt
        case ja
        case jaJp
        case ko
        case koKr
        case lt
        case ltLt
        case lv
        case lvLv
        case ms
        case msMy
        case mt
        case mtMt
        case nb
        case nbNo
        case nl
        case nlNl
        case pl
        case plPl
        case pt
        case ptBr
        case ptPt
        case ro
        case roRo
        case ru
        case ruRu
        case sk
        case skSk
        case sl
        case slSi
        case sv
        case svSe
        case th
        case thTh
        case tr
        case trTr
        case vi
        case viVn
        case zh
        case zhHans
        case zhHantHk
        case zhHantTw
        case zhHk
        case zhTw
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Defaults {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Profile: Hashable, Sendable, JSON.Coded {
        public var businessUrl: String?
        public var doingBusinessAs: String?
        public var productDescription: String?

        public init(businessUrl: String? = nil, doingBusinessAs: String? = nil, productDescription: String? = nil) {
            self.businessUrl = businessUrl
            self.doingBusinessAs = doingBusinessAs
            self.productDescription = productDescription
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Defaults {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Responsibilities: Hashable, Sendable, JSON.Coded {
        public var feesCollector: StripeContracts1.V2.Core.Accounts.Request.Create.Defaults.Responsibilities.FeesCollector
        public var lossesCollector: StripeContracts1.V2.Core.Accounts.Request.Create.Defaults.Responsibilities.LossesCollector

        public init(
            feesCollector: StripeContracts1.V2.Core.Accounts.Request.Create.Defaults.Responsibilities.FeesCollector,
            lossesCollector: StripeContracts1.V2.Core.Accounts.Request.Create.Defaults.Responsibilities.LossesCollector
        ) {
            self.feesCollector = feesCollector
            self.lossesCollector = lossesCollector
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Attestations.PersonsProvided.OwnershipExemptionReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "qualified_entity_exceeds_ownership_threshold": .qualifiedEntityExceedsOwnershipThreshold
            case "qualifies_as_financial_institution": .qualifiesAsFinancialInstitution
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .qualifiedEntityExceedsOwnershipThreshold: "qualified_entity_exceeds_ownership_threshold"
        case .qualifiesAsFinancialInstitution: "qualifies_as_financial_institution"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Attestations.PersonsProvided {
    public enum OwnershipExemptionReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case qualifiedEntityExceedsOwnershipThreshold
        case qualifiesAsFinancialInstitution
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Attestations.TermsOfService {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Account: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var ip: String
        public var userAgent: String?

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, ip: String, userAgent: String? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Attestations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectorshipDeclaration: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ip: String?
        public var userAgent: String?

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, ip: String? = nil, userAgent: String? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Attestations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipDeclaration: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ip: String?
        public var userAgent: String?

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, ip: String? = nil, userAgent: String? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Attestations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersonsProvided: Hashable, Sendable, JSON.Coded {
        public var directors: Bool?
        public var executives: Bool?
        public var owners: Bool?
        public var ownershipExemptionReason: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Attestations.PersonsProvided.OwnershipExemptionReason?

        public init(
            directors: Bool? = nil,
            executives: Bool? = nil,
            owners: Bool? = nil,
            ownershipExemptionReason: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Attestations.PersonsProvided.OwnershipExemptionReason? = nil
        ) {
            self.directors = directors
            self.executives = executives
            self.owners = owners
            self.ownershipExemptionReason = ownershipExemptionReason
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Attestations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepresentativeDeclaration: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ip: String?
        public var userAgent: String?

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, ip: String? = nil, userAgent: String? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Attestations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TermsOfService: Hashable, Sendable, JSON.Coded {
        public var account: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Attestations.TermsOfService.Account?

        public init(account: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Attestations.TermsOfService.Account? = nil) {
            self.account = account
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.AdditionalAddresses.Purpose {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "administrative": .administrative
            case "principal_place_of_business": .principalPlaceOfBusiness
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .administrative: "administrative"
        case .principalPlaceOfBusiness: "principal_place_of_business"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.AdditionalAddresses {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case administrative
        case principalPlaceOfBusiness
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.AnnualRevenue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Amount: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var value: Int64

        public init(currency: String, value: Int64) {
            self.currency = currency
            self.value = value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.BankAccountOwnershipVerification.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.BankAccountOwnershipVerification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.CompanyLicense.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.CompanyLicense {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.CompanyMemorandumOfAssociation.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.CompanyMemorandumOfAssociation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.CompanyMinisterialDecree.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.CompanyMinisterialDecree {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.CompanyRegistrationVerification.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.CompanyRegistrationVerification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.CompanyTaxIdVerification.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.CompanyTaxIdVerification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.PrimaryVerification.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.PrimaryVerification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FrontBack: Hashable, Sendable, JSON.Coded {
        public var front: String
        public var back: String?

        public init(front: String, back: String? = nil) {
            self.front = front
            self.back = back
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.PrimaryVerification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case frontBack = "front_back"
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.ProofOfAddress.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.ProofOfAddress {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.ProofOfRegistration.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.ProofOfRegistration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Signer: Hashable, Sendable, JSON.Coded {
        public var person: String

        public init(person: String) {
            self.person = person
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.ProofOfRegistration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Signer: Hashable, Sendable, JSON.Coded {
        public var person: String

        public init(person: String) {
            self.person = person
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccountOwnershipVerification: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.BankAccountOwnershipVerification.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.BankAccountOwnershipVerification.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyLicense: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.CompanyLicense.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.CompanyLicense.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyMemorandumOfAssociation: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.CompanyMemorandumOfAssociation.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.CompanyMemorandumOfAssociation.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyMinisterialDecree: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.CompanyMinisterialDecree.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.CompanyMinisterialDecree.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyRegistrationVerification: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.CompanyRegistrationVerification.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.CompanyRegistrationVerification.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyTaxIdVerification: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.CompanyTaxIdVerification.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.CompanyTaxIdVerification.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrimaryVerification: Hashable, Sendable, JSON.Coded {
        public var frontBack: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.PrimaryVerification.FrontBack
        public let type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.PrimaryVerification.TypeValue

        public init(frontBack: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.PrimaryVerification.FrontBack) {
            self.frontBack = frontBack
            self.type = .frontBack
        }

        private init(
            frontBack: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.PrimaryVerification.FrontBack,
            type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.PrimaryVerification.TypeValue
        ) {
            self.frontBack = frontBack
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProofOfAddress: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.ProofOfAddress.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.ProofOfAddress.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProofOfRegistration: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.ProofOfRegistration.TypeValue
        public var signer: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.ProofOfRegistration.Signer?

        public init(files: [String], signer: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.ProofOfRegistration.Signer? = nil) {
            self.files = files
            self.signer = signer
            self.type = .files
        }

        private init(
            files: [String],
            type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.ProofOfRegistration.TypeValue,
            signer: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.ProofOfRegistration.Signer?
        ) {
            self.files = files
            self.type = type
            self.signer = signer
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProofOfUltimateBeneficialOwnership: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership.TypeValue
        public var signer: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership.Signer?

        public init(files: [String], signer: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership.Signer? = nil) {
            self.files = files
            self.signer = signer
            self.type = .files
        }

        private init(
            files: [String],
            type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership.TypeValue,
            signer: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership.Signer?
        ) {
            self.files = files
            self.type = type
            self.signer = signer
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.IdNumbers.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ae_crn": .aeCrn
            case "ae_vat": .aeVat
            case "ao_nif": .aoNif
            case "ar_cuit": .arCuit
            case "at_fn": .atFn
            case "at_stn": .atStn
            case "at_vat": .atVat
            case "au_abn": .auAbn
            case "au_acn": .auAcn
            case "au_in": .auIn
            case "az_tin": .azTin
            case "bd_etin": .bdEtin
            case "be_cbe": .beCbe
            case "be_vat": .beVat
            case "bg_uic": .bgUic
            case "bg_vat": .bgVat
            case "br_cnpj": .brCnpj
            case "ca_cn": .caCn
            case "ca_crarr": .caCrarr
            case "ca_gst_hst": .caGstHst
            case "ca_neq": .caNeq
            case "ca_rid": .caRid
            case "ch_chid": .chChid
            case "ch_uid": .chUid
            case "cr_cpj": .crCpj
            case "cr_nite": .crNite
            case "cy_he": .cyHe
            case "cy_tic": .cyTic
            case "cy_vat": .cyVat
            case "cz_ico": .czIco
            case "cz_vat": .czVat
            case "de_hrn": .deHrn
            case "de_stn": .deStn
            case "de_vat": .deVat
            case "dk_cvr": .dkCvr
            case "dk_vat": .dkVat
            case "do_rcn": .doRcn
            case "ee_rk": .eeRk
            case "ee_vat": .eeVat
            case "es_cif": .esCif
            case "es_vat": .esVat
            case "fi_vat": .fiVat
            case "fi_yt": .fiYt
            case "fr_rna": .frRna
            case "fr_siren": .frSiren
            case "fr_vat": .frVat
            case "gb_crn": .gbCrn
            case "gb_vat": .gbVat
            case "gi_crn": .giCrn
            case "gr_afm": .grAfm
            case "gr_gemi": .grGemi
            case "gr_vat": .grVat
            case "gt_nit": .gtNit
            case "hk_br": .hkBr
            case "hk_cr": .hkCr
            case "hr_mbs": .hrMbs
            case "hr_oib": .hrOib
            case "hr_vat": .hrVat
            case "hu_cjs": .huCjs
            case "hu_tin": .huTin
            case "hu_vat": .huVat
            case "ie_crn": .ieCrn
            case "ie_trn": .ieTrn
            case "ie_vat": .ieVat
            case "it_rea": .itRea
            case "it_vat": .itVat
            case "jp_cn": .jpCn
            case "kz_bin": .kzBin
            case "li_uid": .liUid
            case "lt_ccrn": .ltCcrn
            case "lt_vat": .ltVat
            case "lu_nif": .luNif
            case "lu_rcs": .luRcs
            case "lu_vat": .luVat
            case "lv_urn": .lvUrn
            case "lv_vat": .lvVat
            case "mt_crn": .mtCrn
            case "mt_tin": .mtTin
            case "mt_vat": .mtVat
            case "mx_rfc": .mxRfc
            case "my_brn": .myBrn
            case "my_coid": .myCoid
            case "my_itn": .myItn
            case "my_sst": .mySst
            case "mz_nuit": .mzNuit
            case "nl_kvk": .nlKvk
            case "nl_rsin": .nlRsin
            case "nl_vat": .nlVat
            case "no_orgnr": .noOrgnr
            case "nz_bn": .nzBn
            case "nz_ird": .nzIrd
            case "pe_ruc": .peRuc
            case "pk_ntn": .pkNtn
            case "pl_nip": .plNip
            case "pl_regon": .plRegon
            case "pl_vat": .plVat
            case "pt_vat": .ptVat
            case "ro_cui": .roCui
            case "ro_orc": .roOrc
            case "ro_vat": .roVat
            case "sa_crn": .saCrn
            case "sa_tin": .saTin
            case "se_orgnr": .seOrgnr
            case "se_vat": .seVat
            case "sg_uen": .sgUen
            case "si_msp": .siMsp
            case "si_tin": .siTin
            case "si_vat": .siVat
            case "sk_dic": .skDic
            case "sk_ico": .skIco
            case "sk_vat": .skVat
            case "th_crn": .thCrn
            case "th_prn": .thPrn
            case "th_tin": .thTin
            case "us_ein": .usEin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aeCrn: "ae_crn"
        case .aeVat: "ae_vat"
        case .aoNif: "ao_nif"
        case .arCuit: "ar_cuit"
        case .atFn: "at_fn"
        case .atStn: "at_stn"
        case .atVat: "at_vat"
        case .auAbn: "au_abn"
        case .auAcn: "au_acn"
        case .auIn: "au_in"
        case .azTin: "az_tin"
        case .bdEtin: "bd_etin"
        case .beCbe: "be_cbe"
        case .beVat: "be_vat"
        case .bgUic: "bg_uic"
        case .bgVat: "bg_vat"
        case .brCnpj: "br_cnpj"
        case .caCn: "ca_cn"
        case .caCrarr: "ca_crarr"
        case .caGstHst: "ca_gst_hst"
        case .caNeq: "ca_neq"
        case .caRid: "ca_rid"
        case .chChid: "ch_chid"
        case .chUid: "ch_uid"
        case .crCpj: "cr_cpj"
        case .crNite: "cr_nite"
        case .cyHe: "cy_he"
        case .cyTic: "cy_tic"
        case .cyVat: "cy_vat"
        case .czIco: "cz_ico"
        case .czVat: "cz_vat"
        case .deHrn: "de_hrn"
        case .deStn: "de_stn"
        case .deVat: "de_vat"
        case .dkCvr: "dk_cvr"
        case .dkVat: "dk_vat"
        case .doRcn: "do_rcn"
        case .eeRk: "ee_rk"
        case .eeVat: "ee_vat"
        case .esCif: "es_cif"
        case .esVat: "es_vat"
        case .fiVat: "fi_vat"
        case .fiYt: "fi_yt"
        case .frRna: "fr_rna"
        case .frSiren: "fr_siren"
        case .frVat: "fr_vat"
        case .gbCrn: "gb_crn"
        case .gbVat: "gb_vat"
        case .giCrn: "gi_crn"
        case .grAfm: "gr_afm"
        case .grGemi: "gr_gemi"
        case .grVat: "gr_vat"
        case .gtNit: "gt_nit"
        case .hkBr: "hk_br"
        case .hkCr: "hk_cr"
        case .hrMbs: "hr_mbs"
        case .hrOib: "hr_oib"
        case .hrVat: "hr_vat"
        case .huCjs: "hu_cjs"
        case .huTin: "hu_tin"
        case .huVat: "hu_vat"
        case .ieCrn: "ie_crn"
        case .ieTrn: "ie_trn"
        case .ieVat: "ie_vat"
        case .itRea: "it_rea"
        case .itVat: "it_vat"
        case .jpCn: "jp_cn"
        case .kzBin: "kz_bin"
        case .liUid: "li_uid"
        case .ltCcrn: "lt_ccrn"
        case .ltVat: "lt_vat"
        case .luNif: "lu_nif"
        case .luRcs: "lu_rcs"
        case .luVat: "lu_vat"
        case .lvUrn: "lv_urn"
        case .lvVat: "lv_vat"
        case .mtCrn: "mt_crn"
        case .mtTin: "mt_tin"
        case .mtVat: "mt_vat"
        case .mxRfc: "mx_rfc"
        case .myBrn: "my_brn"
        case .myCoid: "my_coid"
        case .myItn: "my_itn"
        case .mySst: "my_sst"
        case .mzNuit: "mz_nuit"
        case .nlKvk: "nl_kvk"
        case .nlRsin: "nl_rsin"
        case .nlVat: "nl_vat"
        case .noOrgnr: "no_orgnr"
        case .nzBn: "nz_bn"
        case .nzIrd: "nz_ird"
        case .peRuc: "pe_ruc"
        case .pkNtn: "pk_ntn"
        case .plNip: "pl_nip"
        case .plRegon: "pl_regon"
        case .plVat: "pl_vat"
        case .ptVat: "pt_vat"
        case .roCui: "ro_cui"
        case .roOrc: "ro_orc"
        case .roVat: "ro_vat"
        case .saCrn: "sa_crn"
        case .saTin: "sa_tin"
        case .seOrgnr: "se_orgnr"
        case .seVat: "se_vat"
        case .sgUen: "sg_uen"
        case .siMsp: "si_msp"
        case .siTin: "si_tin"
        case .siVat: "si_vat"
        case .skDic: "sk_dic"
        case .skIco: "sk_ico"
        case .skVat: "sk_vat"
        case .thCrn: "th_crn"
        case .thPrn: "th_prn"
        case .thTin: "th_tin"
        case .usEin: "us_ein"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.IdNumbers {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aeCrn
        case aeVat
        case aoNif
        case arCuit
        case atFn
        case atStn
        case atVat
        case auAbn
        case auAcn
        case auIn
        case azTin
        case bdEtin
        case beCbe
        case beVat
        case bgUic
        case bgVat
        case brCnpj
        case caCn
        case caCrarr
        case caGstHst
        case caNeq
        case caRid
        case chChid
        case chUid
        case crCpj
        case crNite
        case cyHe
        case cyTic
        case cyVat
        case czIco
        case czVat
        case deHrn
        case deStn
        case deVat
        case dkCvr
        case dkVat
        case doRcn
        case eeRk
        case eeVat
        case esCif
        case esVat
        case fiVat
        case fiYt
        case frRna
        case frSiren
        case frVat
        case gbCrn
        case gbVat
        case giCrn
        case grAfm
        case grGemi
        case grVat
        case gtNit
        case hkBr
        case hkCr
        case hrMbs
        case hrOib
        case hrVat
        case huCjs
        case huTin
        case huVat
        case ieCrn
        case ieTrn
        case ieVat
        case itRea
        case itVat
        case jpCn
        case kzBin
        case liUid
        case ltCcrn
        case ltVat
        case luNif
        case luRcs
        case luVat
        case lvUrn
        case lvVat
        case mtCrn
        case mtTin
        case mtVat
        case mxRfc
        case myBrn
        case myCoid
        case myItn
        case mySst
        case mzNuit
        case nlKvk
        case nlRsin
        case nlVat
        case noOrgnr
        case nzBn
        case nzIrd
        case peRuc
        case pkNtn
        case plNip
        case plRegon
        case plVat
        case ptVat
        case roCui
        case roOrc
        case roVat
        case saCrn
        case saTin
        case seOrgnr
        case seVat
        case sgUen
        case siMsp
        case siTin
        case siVat
        case skDic
        case skIco
        case skVat
        case thCrn
        case thPrn
        case thTin
        case usEin
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.MonthlyEstimatedRevenue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Amount: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var value: Int64

        public init(currency: String, value: Int64) {
            self.currency = currency
            self.value = value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.ScriptAddresses {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kana: Hashable, Sendable, JSON.Coded {
        public var country: String
        public var city: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(country: String, city: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.country = country
            self.city = city
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.ScriptAddresses {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kanji: Hashable, Sendable, JSON.Coded {
        public var country: String
        public var city: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(country: String, city: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.country = country
            self.city = city
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.ScriptNames {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kana: Hashable, Sendable, JSON.Coded {
        public var registeredName: String?

        public init(registeredName: String? = nil) {
            self.registeredName = registeredName
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.ScriptNames {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kanji: Hashable, Sendable, JSON.Coded {
        public var registeredName: String?

        public init(registeredName: String? = nil) {
            self.registeredName = registeredName
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Structure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cooperative": .cooperative
            case "free_zone_establishment": .freeZoneEstablishment
            case "free_zone_llc": .freeZoneLlc
            case "governmental_unit": .governmentalUnit
            case "government_instrumentality": .governmentInstrumentality
            case "incorporated_association": .incorporatedAssociation
            case "incorporated_non_profit": .incorporatedNonProfit
            case "incorporated_partnership": .incorporatedPartnership
            case "limited_liability_partnership": .limitedLiabilityPartnership
            case "llc": .llc
            case "multi_member_llc": .multiMemberLlc
            case "private_company": .privateCompany
            case "private_corporation": .privateCorporation
            case "private_partnership": .privatePartnership
            case "public_company": .publicCompany
            case "public_corporation": .publicCorporation
            case "public_listed_corporation": .publicListedCorporation
            case "public_partnership": .publicPartnership
            case "registered_charity": .registeredCharity
            case "single_member_llc": .singleMemberLlc
            case "sole_establishment": .soleEstablishment
            case "sole_proprietorship": .soleProprietorship
            case "tax_exempt_government_instrumentality": .taxExemptGovernmentInstrumentality
            case "trust": .trust
            case "unincorporated_association": .unincorporatedAssociation
            case "unincorporated_non_profit": .unincorporatedNonProfit
            case "unincorporated_partnership": .unincorporatedPartnership
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cooperative: "cooperative"
        case .freeZoneEstablishment: "free_zone_establishment"
        case .freeZoneLlc: "free_zone_llc"
        case .governmentalUnit: "governmental_unit"
        case .governmentInstrumentality: "government_instrumentality"
        case .incorporatedAssociation: "incorporated_association"
        case .incorporatedNonProfit: "incorporated_non_profit"
        case .incorporatedPartnership: "incorporated_partnership"
        case .limitedLiabilityPartnership: "limited_liability_partnership"
        case .llc: "llc"
        case .multiMemberLlc: "multi_member_llc"
        case .privateCompany: "private_company"
        case .privateCorporation: "private_corporation"
        case .privatePartnership: "private_partnership"
        case .publicCompany: "public_company"
        case .publicCorporation: "public_corporation"
        case .publicListedCorporation: "public_listed_corporation"
        case .publicPartnership: "public_partnership"
        case .registeredCharity: "registered_charity"
        case .singleMemberLlc: "single_member_llc"
        case .soleEstablishment: "sole_establishment"
        case .soleProprietorship: "sole_proprietorship"
        case .taxExemptGovernmentInstrumentality: "tax_exempt_government_instrumentality"
        case .trust: "trust"
        case .unincorporatedAssociation: "unincorporated_association"
        case .unincorporatedNonProfit: "unincorporated_non_profit"
        case .unincorporatedPartnership: "unincorporated_partnership"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalAddresses: Hashable, Sendable, JSON.Coded {
        public var purpose: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.AdditionalAddresses.Purpose
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(
            purpose: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.AdditionalAddresses.Purpose,
            city: String? = nil,
            country: String? = nil,
            line1: String? = nil,
            line2: String? = nil,
            postalCode: String? = nil,
            state: String? = nil,
            town: String? = nil
        ) {
            self.purpose = purpose
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        public var country: String
        public var city: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(country: String, city: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.country = country
            self.city = city
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnualRevenue: Hashable, Sendable, JSON.Coded {
        public var amount: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.AnnualRevenue.Amount?
        public var fiscalYearEnd: String?

        public init(amount: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.AnnualRevenue.Amount? = nil, fiscalYearEnd: String? = nil) {
            self.amount = amount
            self.fiscalYearEnd = fiscalYearEnd
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Documents: Hashable, Sendable, JSON.Coded {
        public var bankAccountOwnershipVerification: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.BankAccountOwnershipVerification?
        public var companyLicense: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.CompanyLicense?
        public var companyMemorandumOfAssociation: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.CompanyMemorandumOfAssociation?
        public var companyMinisterialDecree: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.CompanyMinisterialDecree?
        public var companyRegistrationVerification: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.CompanyRegistrationVerification?
        public var companyTaxIdVerification: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.CompanyTaxIdVerification?
        public var primaryVerification: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.PrimaryVerification?
        public var proofOfAddress: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.ProofOfAddress?
        public var proofOfRegistration: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.ProofOfRegistration?
        public var proofOfUltimateBeneficialOwnership: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership?

        public init(
            bankAccountOwnershipVerification: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.BankAccountOwnershipVerification? = nil,
            companyLicense: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.CompanyLicense? = nil,
            companyMemorandumOfAssociation: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.CompanyMemorandumOfAssociation? = nil,
            companyMinisterialDecree: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.CompanyMinisterialDecree? = nil,
            companyRegistrationVerification: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.CompanyRegistrationVerification? = nil,
            companyTaxIdVerification: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.CompanyTaxIdVerification? = nil,
            primaryVerification: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.PrimaryVerification? = nil,
            proofOfAddress: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.ProofOfAddress? = nil,
            proofOfRegistration: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.ProofOfRegistration? = nil,
            proofOfUltimateBeneficialOwnership: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership? = nil
        ) {
            self.bankAccountOwnershipVerification = bankAccountOwnershipVerification
            self.companyLicense = companyLicense
            self.companyMemorandumOfAssociation = companyMemorandumOfAssociation
            self.companyMinisterialDecree = companyMinisterialDecree
            self.companyRegistrationVerification = companyRegistrationVerification
            self.companyTaxIdVerification = companyTaxIdVerification
            self.primaryVerification = primaryVerification
            self.proofOfAddress = proofOfAddress
            self.proofOfRegistration = proofOfRegistration
            self.proofOfUltimateBeneficialOwnership = proofOfUltimateBeneficialOwnership
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdNumbers: Hashable, Sendable, JSON.Coded {
        public var type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.IdNumbers.TypeValue
        public var value: String
        public var registrar: String?

        public init(type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.IdNumbers.TypeValue, value: String, registrar: String? = nil) {
            self.type = type
            self.value = value
            self.registrar = registrar
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonthlyEstimatedRevenue: Hashable, Sendable, JSON.Coded {
        public var amount: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.MonthlyEstimatedRevenue.Amount?

        public init(amount: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.MonthlyEstimatedRevenue.Amount? = nil) {
            self.amount = amount
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrationDate: Hashable, Sendable, JSON.Coded {
        public var day: Int64
        public var month: Int64
        public var year: Int64

        public init(day: Int64, month: Int64, year: Int64) {
            self.day = day
            self.month = month
            self.year = year
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptAddresses: Hashable, Sendable, JSON.Coded {
        public var kana: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.ScriptAddresses.Kana?
        public var kanji: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.ScriptAddresses.Kanji?

        public init(
            kana: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.ScriptAddresses.Kana? = nil,
            kanji: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.ScriptAddresses.Kanji? = nil
        ) {
            self.kana = kana
            self.kanji = kanji
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptNames: Hashable, Sendable, JSON.Coded {
        public var kana: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.ScriptNames.Kana?
        public var kanji: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.ScriptNames.Kanji?

        public init(
            kana: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.ScriptNames.Kana? = nil,
            kanji: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.ScriptNames.Kanji? = nil
        ) {
            self.kana = kana
            self.kanji = kanji
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails {
    public enum Structure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cooperative
        case freeZoneEstablishment
        case freeZoneLlc
        case governmentalUnit
        case governmentInstrumentality
        case incorporatedAssociation
        case incorporatedNonProfit
        case incorporatedPartnership
        case limitedLiabilityPartnership
        case llc
        case multiMemberLlc
        case privateCompany
        case privateCorporation
        case privatePartnership
        case publicCompany
        case publicCorporation
        case publicListedCorporation
        case publicPartnership
        case registeredCharity
        case singleMemberLlc
        case soleEstablishment
        case soleProprietorship
        case taxExemptGovernmentInstrumentality
        case trust
        case unincorporatedAssociation
        case unincorporatedNonProfit
        case unincorporatedPartnership
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "company": .company
            case "government_entity": .governmentEntity
            case "individual": .individual
            case "non_profit": .nonProfit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .company: "company"
        case .governmentEntity: "government_entity"
        case .individual: "individual"
        case .nonProfit: "non_profit"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.AdditionalAddresses.Purpose {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.AdditionalAddresses {
    public enum Purpose: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case registered
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.AdditionalNames.Purpose {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "alias": .alias
            case "maiden": .maiden
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .alias: "alias"
        case .maiden: "maiden"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.AdditionalNames {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alias
        case maiden
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.CompanyAuthorization.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.CompanyAuthorization {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.Passport.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.Passport {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.PrimaryVerification.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.PrimaryVerification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FrontBack: Hashable, Sendable, JSON.Coded {
        public var front: String
        public var back: String?

        public init(front: String, back: String? = nil) {
            self.front = front
            self.back = back
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.PrimaryVerification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case frontBack = "front_back"
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.SecondaryVerification.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.SecondaryVerification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FrontBack: Hashable, Sendable, JSON.Coded {
        public var front: String
        public var back: String?

        public init(front: String, back: String? = nil) {
            self.front = front
            self.back = back
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.SecondaryVerification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case frontBack = "front_back"
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.Visa.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.Visa {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyAuthorization: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.CompanyAuthorization.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.CompanyAuthorization.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Passport: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.Passport.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.Passport.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrimaryVerification: Hashable, Sendable, JSON.Coded {
        public var frontBack: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.PrimaryVerification.FrontBack
        public let type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.PrimaryVerification.TypeValue

        public init(frontBack: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.PrimaryVerification.FrontBack) {
            self.frontBack = frontBack
            self.type = .frontBack
        }

        private init(
            frontBack: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.PrimaryVerification.FrontBack,
            type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.PrimaryVerification.TypeValue
        ) {
            self.frontBack = frontBack
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecondaryVerification: Hashable, Sendable, JSON.Coded {
        public var frontBack: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.SecondaryVerification.FrontBack
        public let type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.SecondaryVerification.TypeValue

        public init(frontBack: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.SecondaryVerification.FrontBack) {
            self.frontBack = frontBack
            self.type = .frontBack
        }

        private init(
            frontBack: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.SecondaryVerification.FrontBack,
            type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.SecondaryVerification.TypeValue
        ) {
            self.frontBack = frontBack
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Visa: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.Visa.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.Visa.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.IdNumbers.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ae_eid": .aeEid
            case "ao_nif": .aoNif
            case "ar_cuil": .arCuil
            case "ar_dni": .arDni
            case "at_stn": .atStn
            case "az_tin": .azTin
            case "bd_brc": .bdBrc
            case "bd_etin": .bdEtin
            case "bd_nid": .bdNid
            case "be_nrn": .beNrn
            case "bg_ucn": .bgUcn
            case "bn_nric": .bnNric
            case "br_cpf": .brCpf
            case "ca_sin": .caSin
            case "ch_oasi": .chOasi
            case "cl_rut": .clRut
            case "cn_pp": .cnPp
            case "co_nuip": .coNuip
            case "cr_ci": .crCi
            case "cr_cpf": .crCpf
            case "cr_dimex": .crDimex
            case "cr_nite": .crNite
            case "cy_tic": .cyTic
            case "cz_rc": .czRc
            case "de_stn": .deStn
            case "dk_cpr": .dkCpr
            case "do_cie": .doCie
            case "do_rcn": .doRcn
            case "ec_ci": .ecCi
            case "ee_ik": .eeIk
            case "es_nif": .esNif
            case "fi_hetu": .fiHetu
            case "fr_nir": .frNir
            case "gb_nino": .gbNino
            case "gr_afm": .grAfm
            case "gt_nit": .gtNit
            case "hk_id": .hkId
            case "hr_oib": .hrOib
            case "hu_ad": .huAd
            case "id_nik": .idNik
            case "ie_ppsn": .iePpsn
            case "is_kt": .isKt
            case "it_cf": .itCf
            case "jp_inc": .jpInc
            case "ke_pin": .kePin
            case "kz_iin": .kzIin
            case "li_peid": .liPeid
            case "lt_ak": .ltAk
            case "lu_nif": .luNif
            case "lv_pk": .lvPk
            case "mx_rfc": .mxRfc
            case "my_nric": .myNric
            case "mz_nuit": .mzNuit
            case "ng_nin": .ngNin
            case "nl_bsn": .nlBsn
            case "no_nin": .noNin
            case "nz_ird": .nzIrd
            case "pe_dni": .peDni
            case "pk_cnic": .pkCnic
            case "pk_snic": .pkSnic
            case "pl_pesel": .plPesel
            case "pt_nif": .ptNif
            case "ro_cnp": .roCnp
            case "rs_jmbg": .rsJmbg
            case "sa_tin": .saTin
            case "se_pin": .sePin
            case "sg_fin": .sgFin
            case "sg_nric": .sgNric
            case "sk_dic": .skDic
            case "th_lc": .thLc
            case "th_pin": .thPin
            case "tr_tin": .trTin
            case "us_itin": .usItin
            case "us_itin_last_4": .usItinLast4
            case "us_ssn": .usSsn
            case "us_ssn_last_4": .usSsnLast4
            case "uy_dni": .uyDni
            case "za_id": .zaId
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aeEid: "ae_eid"
        case .aoNif: "ao_nif"
        case .arCuil: "ar_cuil"
        case .arDni: "ar_dni"
        case .atStn: "at_stn"
        case .azTin: "az_tin"
        case .bdBrc: "bd_brc"
        case .bdEtin: "bd_etin"
        case .bdNid: "bd_nid"
        case .beNrn: "be_nrn"
        case .bgUcn: "bg_ucn"
        case .bnNric: "bn_nric"
        case .brCpf: "br_cpf"
        case .caSin: "ca_sin"
        case .chOasi: "ch_oasi"
        case .clRut: "cl_rut"
        case .cnPp: "cn_pp"
        case .coNuip: "co_nuip"
        case .crCi: "cr_ci"
        case .crCpf: "cr_cpf"
        case .crDimex: "cr_dimex"
        case .crNite: "cr_nite"
        case .cyTic: "cy_tic"
        case .czRc: "cz_rc"
        case .deStn: "de_stn"
        case .dkCpr: "dk_cpr"
        case .doCie: "do_cie"
        case .doRcn: "do_rcn"
        case .ecCi: "ec_ci"
        case .eeIk: "ee_ik"
        case .esNif: "es_nif"
        case .fiHetu: "fi_hetu"
        case .frNir: "fr_nir"
        case .gbNino: "gb_nino"
        case .grAfm: "gr_afm"
        case .gtNit: "gt_nit"
        case .hkId: "hk_id"
        case .hrOib: "hr_oib"
        case .huAd: "hu_ad"
        case .idNik: "id_nik"
        case .iePpsn: "ie_ppsn"
        case .isKt: "is_kt"
        case .itCf: "it_cf"
        case .jpInc: "jp_inc"
        case .kePin: "ke_pin"
        case .kzIin: "kz_iin"
        case .liPeid: "li_peid"
        case .ltAk: "lt_ak"
        case .luNif: "lu_nif"
        case .lvPk: "lv_pk"
        case .mxRfc: "mx_rfc"
        case .myNric: "my_nric"
        case .mzNuit: "mz_nuit"
        case .ngNin: "ng_nin"
        case .nlBsn: "nl_bsn"
        case .noNin: "no_nin"
        case .nzIrd: "nz_ird"
        case .peDni: "pe_dni"
        case .pkCnic: "pk_cnic"
        case .pkSnic: "pk_snic"
        case .plPesel: "pl_pesel"
        case .ptNif: "pt_nif"
        case .roCnp: "ro_cnp"
        case .rsJmbg: "rs_jmbg"
        case .saTin: "sa_tin"
        case .sePin: "se_pin"
        case .sgFin: "sg_fin"
        case .sgNric: "sg_nric"
        case .skDic: "sk_dic"
        case .thLc: "th_lc"
        case .thPin: "th_pin"
        case .trTin: "tr_tin"
        case .usItin: "us_itin"
        case .usItinLast4: "us_itin_last_4"
        case .usSsn: "us_ssn"
        case .usSsnLast4: "us_ssn_last_4"
        case .uyDni: "uy_dni"
        case .zaId: "za_id"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.IdNumbers {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aeEid
        case aoNif
        case arCuil
        case arDni
        case atStn
        case azTin
        case bdBrc
        case bdEtin
        case bdNid
        case beNrn
        case bgUcn
        case bnNric
        case brCpf
        case caSin
        case chOasi
        case clRut
        case cnPp
        case coNuip
        case crCi
        case crCpf
        case crDimex
        case crNite
        case cyTic
        case czRc
        case deStn
        case dkCpr
        case doCie
        case doRcn
        case ecCi
        case eeIk
        case esNif
        case fiHetu
        case frNir
        case gbNino
        case grAfm
        case gtNit
        case hkId
        case hrOib
        case huAd
        case idNik
        case iePpsn
        case isKt
        case itCf
        case jpInc
        case kePin
        case kzIin
        case liPeid
        case ltAk
        case luNif
        case lvPk
        case mxRfc
        case myNric
        case mzNuit
        case ngNin
        case nlBsn
        case noNin
        case nzIrd
        case peDni
        case pkCnic
        case pkSnic
        case plPesel
        case ptNif
        case roCnp
        case rsJmbg
        case saTin
        case sePin
        case sgFin
        case sgNric
        case skDic
        case thLc
        case thPin
        case trTin
        case usItin
        case usItinLast4
        case usSsn
        case usSsnLast4
        case uyDni
        case zaId
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.LegalGender {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "female": .female
            case "male": .male
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .female: "female"
        case .male: "male"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.PoliticalExposure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "existing": .existing
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .existing: "existing"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.ScriptAddresses {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kana: Hashable, Sendable, JSON.Coded {
        public var country: String
        public var city: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(country: String, city: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.country = country
            self.city = city
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.ScriptAddresses {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kanji: Hashable, Sendable, JSON.Coded {
        public var country: String
        public var city: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(country: String, city: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.country = country
            self.city = city
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.ScriptNames {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kana: Hashable, Sendable, JSON.Coded {
        public var givenName: String?
        public var surname: String?

        public init(givenName: String? = nil, surname: String? = nil) {
            self.givenName = givenName
            self.surname = surname
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.ScriptNames {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kanji: Hashable, Sendable, JSON.Coded {
        public var givenName: String?
        public var surname: String?

        public init(givenName: String? = nil, surname: String? = nil) {
            self.givenName = givenName
            self.surname = surname
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalAddresses: Hashable, Sendable, JSON.Coded {
        public var country: String
        public let purpose: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.AdditionalAddresses.Purpose
        public var city: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(country: String, city: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.country = country
            self.city = city
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
            self.purpose = .registered
        }

        private init(
            country: String,
            purpose: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.AdditionalAddresses.Purpose,
            city: String?,
            line1: String?,
            line2: String?,
            postalCode: String?,
            state: String?,
            town: String?
        ) {
            self.country = country
            self.purpose = purpose
            self.city = city
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalNames: Hashable, Sendable, JSON.Coded {
        public var purpose: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.AdditionalNames.Purpose
        public var fullName: String?
        public var givenName: String?
        public var surname: String?

        public init(purpose: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.AdditionalNames.Purpose, fullName: String? = nil, givenName: String? = nil, surname: String? = nil) {
            self.purpose = purpose
            self.fullName = fullName
            self.givenName = givenName
            self.surname = surname
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        public var country: String
        public var city: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(country: String, city: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.country = country
            self.city = city
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateOfBirth: Hashable, Sendable, JSON.Coded {
        public var day: Int64
        public var month: Int64
        public var year: Int64

        public init(day: Int64, month: Int64, year: Int64) {
            self.day = day
            self.month = month
            self.year = year
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Documents: Hashable, Sendable, JSON.Coded {
        public var companyAuthorization: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.CompanyAuthorization?
        public var passport: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.Passport?
        public var primaryVerification: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.PrimaryVerification?
        public var secondaryVerification: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.SecondaryVerification?
        public var visa: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.Visa?

        public init(
            companyAuthorization: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.CompanyAuthorization? = nil,
            passport: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.Passport? = nil,
            primaryVerification: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.PrimaryVerification? = nil,
            secondaryVerification: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.SecondaryVerification? = nil,
            visa: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents.Visa? = nil
        ) {
            self.companyAuthorization = companyAuthorization
            self.passport = passport
            self.primaryVerification = primaryVerification
            self.secondaryVerification = secondaryVerification
            self.visa = visa
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdNumbers: Hashable, Sendable, JSON.Coded {
        public var type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.IdNumbers.TypeValue
        public var value: String

        public init(type: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.IdNumbers.TypeValue, value: String) {
            self.type = type
            self.value = value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual {
    public enum LegalGender: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case female
        case male
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual {
    public enum PoliticalExposure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case existing
        case none
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Relationship: Hashable, Sendable, JSON.Coded {
        public var director: Bool?
        public var executive: Bool?
        public var owner: Bool?
        public var percentOwnership: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var title: String?

        public init(director: Bool? = nil, executive: Bool? = nil, owner: Bool? = nil, percentOwnership: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, title: String? = nil) {
            self.director = director
            self.executive = executive
            self.owner = owner
            self.percentOwnership = percentOwnership
            self.title = title
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptAddresses: Hashable, Sendable, JSON.Coded {
        public var kana: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.ScriptAddresses.Kana?
        public var kanji: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.ScriptAddresses.Kanji?

        public init(
            kana: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.ScriptAddresses.Kana? = nil,
            kanji: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.ScriptAddresses.Kanji? = nil
        ) {
            self.kana = kana
            self.kanji = kanji
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptNames: Hashable, Sendable, JSON.Coded {
        public var kana: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.ScriptNames.Kana?
        public var kanji: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.ScriptNames.Kanji?

        public init(
            kana: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.ScriptNames.Kana? = nil,
            kanji: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.ScriptNames.Kanji? = nil
        ) {
            self.kana = kana
            self.kanji = kanji
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attestations: Hashable, Sendable, JSON.Coded {
        public var directorshipDeclaration: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Attestations.DirectorshipDeclaration?
        public var ownershipDeclaration: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Attestations.OwnershipDeclaration?
        public var personsProvided: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Attestations.PersonsProvided?
        public var representativeDeclaration: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Attestations.RepresentativeDeclaration?
        public var termsOfService: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Attestations.TermsOfService?

        public init(
            directorshipDeclaration: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Attestations.DirectorshipDeclaration? = nil,
            ownershipDeclaration: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Attestations.OwnershipDeclaration? = nil,
            personsProvided: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Attestations.PersonsProvided? = nil,
            representativeDeclaration: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Attestations.RepresentativeDeclaration? = nil,
            termsOfService: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Attestations.TermsOfService? = nil
        ) {
            self.directorshipDeclaration = directorshipDeclaration
            self.ownershipDeclaration = ownershipDeclaration
            self.personsProvided = personsProvided
            self.representativeDeclaration = representativeDeclaration
            self.termsOfService = termsOfService
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessDetails: Hashable, Sendable, JSON.Coded {
        public var additionalAddresses: [StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.AdditionalAddresses]?
        public var address: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Address?
        public var annualRevenue: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.AnnualRevenue?
        public var documents: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents?
        public var estimatedWorkerCount: Int64?
        public var idNumbers: [StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.IdNumbers]?
        public var monthlyEstimatedRevenue: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.MonthlyEstimatedRevenue?
        public var phone: String?
        public var registeredName: String?
        public var registrationDate: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.RegistrationDate?
        public var scriptAddresses: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.ScriptAddresses?
        public var scriptNames: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.ScriptNames?
        public var structure: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Structure?

        @inline(never)
        public init(
            additionalAddresses: [StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.AdditionalAddresses]? = nil,
            address: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Address? = nil,
            annualRevenue: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.AnnualRevenue? = nil,
            documents: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Documents? = nil,
            estimatedWorkerCount: Int64? = nil,
            idNumbers: [StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.IdNumbers]? = nil,
            monthlyEstimatedRevenue: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.MonthlyEstimatedRevenue? = nil,
            phone: String? = nil,
            registeredName: String? = nil,
            registrationDate: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.RegistrationDate? = nil,
            scriptAddresses: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.ScriptAddresses? = nil,
            scriptNames: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.ScriptNames? = nil,
            structure: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails.Structure? = nil
        ) {
            self.additionalAddresses = additionalAddresses
            self.address = address
            self.annualRevenue = annualRevenue
            self.documents = documents
            self.estimatedWorkerCount = estimatedWorkerCount
            self.idNumbers = idNumbers
            self.monthlyEstimatedRevenue = monthlyEstimatedRevenue
            self.phone = phone
            self.registeredName = registeredName
            self.registrationDate = registrationDate
            self.scriptAddresses = scriptAddresses
            self.scriptNames = scriptNames
            self.structure = structure
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case company
        case governmentEntity
        case individual
        case nonProfit
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Identity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Individual: Hashable, Sendable, JSON.Coded {
        public var additionalAddresses: [StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.AdditionalAddresses]?
        public var additionalNames: [StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.AdditionalNames]?
        public var address: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Address?
        public var dateOfBirth: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.DateOfBirth?
        public var documents: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents?
        public var email: String?
        public var givenName: String?
        public var idNumbers: [StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.IdNumbers]?
        public var legalGender: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.LegalGender?
        public var metadata: [String: String]?
        public var nationalities: [String]?
        public var phone: String?
        public var politicalExposure: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.PoliticalExposure?
        public var relationship: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Relationship?
        public var scriptAddresses: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.ScriptAddresses?
        public var scriptNames: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.ScriptNames?
        public var surname: String?

        @inline(never)
        public init(
            additionalAddresses: [StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.AdditionalAddresses]? = nil,
            additionalNames: [StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.AdditionalNames]? = nil,
            address: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Address? = nil,
            dateOfBirth: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.DateOfBirth? = nil,
            documents: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Documents? = nil,
            email: String? = nil,
            givenName: String? = nil,
            idNumbers: [StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.IdNumbers]? = nil,
            legalGender: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.LegalGender? = nil,
            metadata: [String: String]? = nil,
            nationalities: [String]? = nil,
            phone: String? = nil,
            politicalExposure: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.PoliticalExposure? = nil,
            relationship: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.Relationship? = nil,
            scriptAddresses: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.ScriptAddresses? = nil,
            scriptNames: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual.ScriptNames? = nil,
            surname: String? = nil
        ) {
            self.additionalAddresses = additionalAddresses
            self.additionalNames = additionalNames
            self.address = address
            self.dateOfBirth = dateOfBirth
            self.documents = documents
            self.email = email
            self.givenName = givenName
            self.idNumbers = idNumbers
            self.legalGender = legalGender
            self.metadata = metadata
            self.nationalities = nationalities
            self.phone = phone
            self.politicalExposure = politicalExposure
            self.relationship = relationship
            self.scriptAddresses = scriptAddresses
            self.scriptNames = scriptNames
            self.surname = surname
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create.Include {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "configuration.customer": .configurationCustomer
            case "configuration.merchant": .configurationMerchant
            case "configuration.recipient": .configurationRecipient
            case "defaults": .defaults
            case "future_requirements": .futureRequirements
            case "identity": .identity
            case "requirements": .requirements
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .configurationCustomer: "configuration.customer"
        case .configurationMerchant: "configuration.merchant"
        case .configurationRecipient: "configuration.recipient"
        case .defaults: "defaults"
        case .futureRequirements: "future_requirements"
        case .identity: "identity"
        case .requirements: "requirements"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configuration: Hashable, Sendable, JSON.Coded {
        public var customer: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer?
        public var merchant: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant?
        public var recipient: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient?

        @inline(never)
        public init(
            customer: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Customer? = nil,
            merchant: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Merchant? = nil,
            recipient: StripeContracts1.V2.Core.Accounts.Request.Create.Configuration.Recipient? = nil
        ) {
            self.customer = customer
            self.merchant = merchant
            self.recipient = recipient
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create {
    public enum Dashboard: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case express
        case full
        case none
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Defaults: Hashable, Sendable, JSON.Coded {
        public var currency: String?
        public var locales: [StripeContracts1.V2.Core.Accounts.Request.Create.Defaults.Locales]?
        public var profile: StripeContracts1.V2.Core.Accounts.Request.Create.Defaults.Profile?
        public var responsibilities: StripeContracts1.V2.Core.Accounts.Request.Create.Defaults.Responsibilities?

        public init(
            currency: String? = nil,
            locales: [StripeContracts1.V2.Core.Accounts.Request.Create.Defaults.Locales]? = nil,
            profile: StripeContracts1.V2.Core.Accounts.Request.Create.Defaults.Profile? = nil,
            responsibilities: StripeContracts1.V2.Core.Accounts.Request.Create.Defaults.Responsibilities? = nil
        ) {
            self.currency = currency
            self.locales = locales
            self.profile = profile
            self.responsibilities = responsibilities
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Identity: Hashable, Sendable, JSON.Coded {
        public var attestations: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Attestations?
        public var businessDetails: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails?
        public var country: String?
        public var entityType: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.EntityType?
        public var individual: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual?

        @inline(never)
        public init(
            attestations: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Attestations? = nil,
            businessDetails: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.BusinessDetails? = nil,
            country: String? = nil,
            entityType: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.EntityType? = nil,
            individual: StripeContracts1.V2.Core.Accounts.Request.Create.Identity.Individual? = nil
        ) {
            self.attestations = attestations
            self.businessDetails = businessDetails
            self.country = country
            self.entityType = entityType
            self.individual = individual
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Create {
    public enum Include: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case configurationCustomer
        case configurationMerchant
        case configurationRecipient
        case defaults
        case futureRequirements
        case identity
        case requirements
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.GetQuery.Include {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.GetQuery {
    public enum Include: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case configurationCustomer = "configuration.customer"
        case configurationMerchant = "configuration.merchant"
        case configurationRecipient = "configuration.recipient"
        case defaults
        case futureRequirements = "future_requirements"
        case identity
        case requirements
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.Core.Accounts.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.AutomaticIndirectTax.Exempt {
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

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.AutomaticIndirectTax.ValidateLocation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "deferred": .deferred
            case "immediately": .immediately
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .deferred: "deferred"
        case .immediately: "immediately"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.AutomaticIndirectTax {
    public enum Exempt: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exempt
        case none
        case reverse
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.AutomaticIndirectTax {
    public enum ValidateLocation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case deferred
        case immediately
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.Billing.Invoice.Rendering.AmountTaxDisplay {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exclude_tax": .excludeTax
            case "include_inclusive_tax": .includeInclusiveTax
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .excludeTax: "exclude_tax"
        case .includeInclusiveTax: "include_inclusive_tax"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.Billing.Invoice.Rendering {
    public enum AmountTaxDisplay: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case excludeTax
        case includeInclusiveTax
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.Billing.Invoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFields: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.Billing.Invoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rendering: Hashable, Sendable, JSON.Coded {
        public var amountTaxDisplay: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.Billing.Invoice.Rendering.AmountTaxDisplay?
        public var template: String?

        public init(amountTaxDisplay: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.Billing.Invoice.Rendering.AmountTaxDisplay? = nil, template: String? = nil) {
            self.amountTaxDisplay = amountTaxDisplay
            self.template = template
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.Billing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invoice: Hashable, Sendable, JSON.Coded {
        public var customFields: [StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.Billing.Invoice.CustomFields]?
        public var footer: String?
        public var nextSequence: Int64?
        public var prefix: String?
        public var rendering: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.Billing.Invoice.Rendering?

        public init(
            customFields: [StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.Billing.Invoice.CustomFields]? = nil,
            footer: String? = nil,
            nextSequence: Int64? = nil,
            prefix: String? = nil,
            rendering: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.Billing.Invoice.Rendering? = nil
        ) {
            self.customFields = customFields
            self.footer = footer
            self.nextSequence = nextSequence
            self.prefix = prefix
            self.rendering = rendering
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomaticIndirectTax: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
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

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomaticIndirectTax: Hashable, Sendable, JSON.Coded {
        public var exempt: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.AutomaticIndirectTax.Exempt?
        public var ipAddress: String?
        public var validateLocation: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.AutomaticIndirectTax.ValidateLocation?

        public init(
            exempt: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.AutomaticIndirectTax.Exempt? = nil,
            ipAddress: String? = nil,
            validateLocation: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.AutomaticIndirectTax.ValidateLocation? = nil
        ) {
            self.exempt = exempt
            self.ipAddress = ipAddress
            self.validateLocation = validateLocation
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Billing: Hashable, Sendable, JSON.Coded {
        public var defaultPaymentMethod: String?
        public var invoice: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.Billing.Invoice?

        public init(defaultPaymentMethod: String? = nil, invoice: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.Billing.Invoice? = nil) {
            self.defaultPaymentMethod = defaultPaymentMethod
            self.invoice = invoice
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capabilities: Hashable, Sendable, JSON.Coded {
        public var automaticIndirectTax: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.Capabilities.AutomaticIndirectTax?

        public init(automaticIndirectTax: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.Capabilities.AutomaticIndirectTax? = nil) {
            self.automaticIndirectTax = automaticIndirectTax
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shipping: Hashable, Sendable, JSON.Coded {
        public var address: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.Shipping.Address?
        public var name: String?
        public var phone: String?

        public init(address: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.Shipping.Address? = nil, name: String? = nil, phone: String? = nil) {
            self.address = address
            self.name = name
            self.phone = phone
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AchDebitPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AcssDebitPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AffirmPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AfterpayClearpayPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlmaPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmazonPayPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuBecsDebitPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BacsDebitPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BancontactPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BilliePayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlikPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlikRecurringPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoletoPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CartesBancairesPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CashappPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EpsPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FpxPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GbBankTransferPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrabpayPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdealPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JcbPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JpBankTransferPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KakaoPayPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KlarnaPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KonbiniPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KrCardPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MbWayPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MobilepayPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultibancoPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MxBankTransferPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NaverPayPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NzBankAccountBecsDebitPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OxxoPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct P24Payments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayByBankPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaycoPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaynowPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaypayPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PixPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptpayPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevolutPayPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamsungPayPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SatispayPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SepaBankTransferPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SepaDebitPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SequraPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SunbitPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SwishPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwintPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsBankTransferPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WeroPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZipPayments: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.CardPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeclineOn: Hashable, Sendable, JSON.Coded {
        public var avsFailure: Bool?
        public var cvcFailure: Bool?

        public init(avsFailure: Bool? = nil, cvcFailure: Bool? = nil) {
            self.avsFailure = avsFailure
            self.cvcFailure = cvcFailure
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.KonbiniPayments.Support {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hours: Hashable, Sendable, JSON.Coded {
        public var endTime: String?
        public var startTime: String?

        public init(endTime: String? = nil, startTime: String? = nil) {
            self.endTime = endTime
            self.startTime = startTime
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.KonbiniPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Support: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var hours: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.KonbiniPayments.Support.Hours?
        public var phone: String?

        public init(email: String? = nil, hours: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.KonbiniPayments.Support.Hours? = nil, phone: String? = nil) {
            self.email = email
            self.hours = hours
            self.phone = phone
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.PaypayPayments.GoodsType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "digital_content": .digitalContent
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .digitalContent: "digital_content"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.PaypayPayments.Site.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accessible": .accessible
            case "in_development": .inDevelopment
            case "restricted": .restricted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accessible: "accessible"
        case .inDevelopment: "in_development"
        case .restricted: "restricted"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.PaypayPayments.Site {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InDevelopment: Hashable, Sendable, JSON.Coded {
        public var password: String?
        public var username: String?

        public init(password: String? = nil, username: String? = nil) {
            self.password = password
            self.username = username
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.PaypayPayments.Site {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Restricted: Hashable, Sendable, JSON.Coded {
        public var paymentFlowFile: String?

        public init(paymentFlowFile: String? = nil) {
            self.paymentFlowFile = paymentFlowFile
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.PaypayPayments.Site {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessible
        case inDevelopment
        case restricted
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.PaypayPayments {
    public enum GoodsType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case digitalContent
        case other
        case otherValue(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.PaypayPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Site: Hashable, Sendable, JSON.Coded {
        public var accessible: JSON?
        public var inDevelopment: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.PaypayPayments.Site.InDevelopment?
        public var restricted: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.PaypayPayments.Site.Restricted?
        public var type: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.PaypayPayments.Site.TypeValue?

        public init(
            accessible: JSON? = nil,
            inDevelopment: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.PaypayPayments.Site.InDevelopment? = nil,
            restricted: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.PaypayPayments.Site.Restricted? = nil,
            type: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.PaypayPayments.Site.TypeValue? = nil
        ) {
            self.accessible = accessible
            self.inDevelopment = inDevelopment
            self.restricted = restricted
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.ScriptStatementDescriptor {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kana: Hashable, Sendable, JSON.Coded {
        public var descriptor: String?
        public var prefix: String?

        public init(descriptor: String? = nil, prefix: String? = nil) {
            self.descriptor = descriptor
            self.prefix = prefix
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.ScriptStatementDescriptor {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kanji: Hashable, Sendable, JSON.Coded {
        public var descriptor: String?
        public var prefix: String?

        public init(descriptor: String? = nil, prefix: String? = nil) {
            self.descriptor = descriptor
            self.prefix = prefix
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Support {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BacsDebitPayments: Hashable, Sendable, JSON.Coded {
        public var displayName: String?

        public init(displayName: String? = nil) {
            self.displayName = displayName
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Branding: Hashable, Sendable, JSON.Coded {
        public var icon: String?
        public var logo: String?
        public var primaryColor: String?
        public var secondaryColor: String?

        public init(icon: String? = nil, logo: String? = nil, primaryColor: String? = nil, secondaryColor: String? = nil) {
            self.icon = icon
            self.logo = logo
            self.primaryColor = primaryColor
            self.secondaryColor = secondaryColor
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capabilities: Hashable, Sendable, JSON.Coded {
        public var achDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.AchDebitPayments?
        public var acssDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.AcssDebitPayments?
        public var affirmPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.AffirmPayments?
        public var afterpayClearpayPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.AfterpayClearpayPayments?
        public var almaPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.AlmaPayments?
        public var amazonPayPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.AmazonPayPayments?
        public var auBecsDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.AuBecsDebitPayments?
        public var bacsDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.BacsDebitPayments?
        public var bancontactPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.BancontactPayments?
        public var billiePayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.BilliePayments?
        public var blikPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.BlikPayments?
        public var blikRecurringPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.BlikRecurringPayments?
        public var boletoPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.BoletoPayments?
        public var cardPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.CardPayments?
        public var cartesBancairesPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.CartesBancairesPayments?
        public var cashappPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.CashappPayments?
        public var epsPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.EpsPayments?
        public var fpxPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.FpxPayments?
        public var gbBankTransferPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.GbBankTransferPayments?
        public var grabpayPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.GrabpayPayments?
        public var idealPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.IdealPayments?
        public var jcbPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.JcbPayments?
        public var jpBankTransferPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.JpBankTransferPayments?
        public var kakaoPayPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.KakaoPayPayments?
        public var klarnaPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.KlarnaPayments?
        public var konbiniPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.KonbiniPayments?
        public var krCardPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.KrCardPayments?
        public var linkPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.LinkPayments?
        public var mbWayPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.MbWayPayments?
        public var mobilepayPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.MobilepayPayments?
        public var multibancoPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.MultibancoPayments?
        public var mxBankTransferPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.MxBankTransferPayments?
        public var naverPayPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.NaverPayPayments?
        public var nzBankAccountBecsDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.NzBankAccountBecsDebitPayments?
        public var oxxoPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.OxxoPayments?
        public var p24Payments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.P24Payments?
        public var payByBankPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.PayByBankPayments?
        public var paycoPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.PaycoPayments?
        public var paynowPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.PaynowPayments?
        public var paypayPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.PaypayPayments?
        public var pixPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.PixPayments?
        public var promptpayPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.PromptpayPayments?
        public var revolutPayPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.RevolutPayPayments?
        public var samsungPayPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.SamsungPayPayments?
        public var satispayPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.SatispayPayments?
        public var sepaBankTransferPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.SepaBankTransferPayments?
        public var sepaDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.SepaDebitPayments?
        public var sequraPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.SequraPayments?
        public var sunbitPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.SunbitPayments?
        public var swishPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.SwishPayments?
        public var twintPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.TwintPayments?
        public var usBankTransferPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.UsBankTransferPayments?
        public var weroPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.WeroPayments?
        public var zipPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.ZipPayments?

        public init(
            achDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.AchDebitPayments? = nil,
            acssDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.AcssDebitPayments? = nil,
            affirmPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.AffirmPayments? = nil,
            afterpayClearpayPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.AfterpayClearpayPayments? = nil,
            almaPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.AlmaPayments? = nil,
            amazonPayPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.AmazonPayPayments? = nil,
            auBecsDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.AuBecsDebitPayments? = nil,
            bacsDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.BacsDebitPayments? = nil,
            bancontactPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.BancontactPayments? = nil,
            billiePayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.BilliePayments? = nil,
            blikPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.BlikPayments? = nil,
            blikRecurringPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.BlikRecurringPayments? = nil,
            boletoPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.BoletoPayments? = nil,
            cardPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.CardPayments? = nil,
            cartesBancairesPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.CartesBancairesPayments? = nil,
            cashappPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.CashappPayments? = nil,
            epsPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.EpsPayments? = nil,
            fpxPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.FpxPayments? = nil,
            gbBankTransferPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.GbBankTransferPayments? = nil,
            grabpayPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.GrabpayPayments? = nil,
            idealPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.IdealPayments? = nil,
            jcbPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.JcbPayments? = nil,
            jpBankTransferPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.JpBankTransferPayments? = nil,
            kakaoPayPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.KakaoPayPayments? = nil,
            klarnaPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.KlarnaPayments? = nil,
            konbiniPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.KonbiniPayments? = nil,
            krCardPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.KrCardPayments? = nil,
            linkPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.LinkPayments? = nil,
            mbWayPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.MbWayPayments? = nil,
            mobilepayPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.MobilepayPayments? = nil,
            multibancoPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.MultibancoPayments? = nil,
            mxBankTransferPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.MxBankTransferPayments? = nil,
            naverPayPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.NaverPayPayments? = nil,
            nzBankAccountBecsDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.NzBankAccountBecsDebitPayments? = nil,
            oxxoPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.OxxoPayments? = nil,
            p24Payments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.P24Payments? = nil,
            payByBankPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.PayByBankPayments? = nil,
            paycoPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.PaycoPayments? = nil,
            paynowPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.PaynowPayments? = nil,
            paypayPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.PaypayPayments? = nil,
            pixPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.PixPayments? = nil,
            promptpayPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.PromptpayPayments? = nil,
            revolutPayPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.RevolutPayPayments? = nil,
            samsungPayPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.SamsungPayPayments? = nil,
            satispayPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.SatispayPayments? = nil,
            sepaBankTransferPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.SepaBankTransferPayments? = nil,
            sepaDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.SepaDebitPayments? = nil,
            sequraPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.SequraPayments? = nil,
            sunbitPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.SunbitPayments? = nil,
            swishPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.SwishPayments? = nil,
            twintPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.TwintPayments? = nil,
            usBankTransferPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.UsBankTransferPayments? = nil,
            weroPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.WeroPayments? = nil,
            zipPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities.ZipPayments? = nil
        ) {
            self.achDebitPayments = achDebitPayments
            self.acssDebitPayments = acssDebitPayments
            self.affirmPayments = affirmPayments
            self.afterpayClearpayPayments = afterpayClearpayPayments
            self.almaPayments = almaPayments
            self.amazonPayPayments = amazonPayPayments
            self.auBecsDebitPayments = auBecsDebitPayments
            self.bacsDebitPayments = bacsDebitPayments
            self.bancontactPayments = bancontactPayments
            self.billiePayments = billiePayments
            self.blikPayments = blikPayments
            self.blikRecurringPayments = blikRecurringPayments
            self.boletoPayments = boletoPayments
            self.cardPayments = cardPayments
            self.cartesBancairesPayments = cartesBancairesPayments
            self.cashappPayments = cashappPayments
            self.epsPayments = epsPayments
            self.fpxPayments = fpxPayments
            self.gbBankTransferPayments = gbBankTransferPayments
            self.grabpayPayments = grabpayPayments
            self.idealPayments = idealPayments
            self.jcbPayments = jcbPayments
            self.jpBankTransferPayments = jpBankTransferPayments
            self.kakaoPayPayments = kakaoPayPayments
            self.klarnaPayments = klarnaPayments
            self.konbiniPayments = konbiniPayments
            self.krCardPayments = krCardPayments
            self.linkPayments = linkPayments
            self.mbWayPayments = mbWayPayments
            self.mobilepayPayments = mobilepayPayments
            self.multibancoPayments = multibancoPayments
            self.mxBankTransferPayments = mxBankTransferPayments
            self.naverPayPayments = naverPayPayments
            self.nzBankAccountBecsDebitPayments = nzBankAccountBecsDebitPayments
            self.oxxoPayments = oxxoPayments
            self.p24Payments = p24Payments
            self.payByBankPayments = payByBankPayments
            self.paycoPayments = paycoPayments
            self.paynowPayments = paynowPayments
            self.paypayPayments = paypayPayments
            self.pixPayments = pixPayments
            self.promptpayPayments = promptpayPayments
            self.revolutPayPayments = revolutPayPayments
            self.samsungPayPayments = samsungPayPayments
            self.satispayPayments = satispayPayments
            self.sepaBankTransferPayments = sepaBankTransferPayments
            self.sepaDebitPayments = sepaDebitPayments
            self.sequraPayments = sequraPayments
            self.sunbitPayments = sunbitPayments
            self.swishPayments = swishPayments
            self.twintPayments = twintPayments
            self.usBankTransferPayments = usBankTransferPayments
            self.weroPayments = weroPayments
            self.zipPayments = zipPayments
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardPayments: Hashable, Sendable, JSON.Coded {
        public var declineOn: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.CardPayments.DeclineOn?

        public init(declineOn: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.CardPayments.DeclineOn? = nil) {
            self.declineOn = declineOn
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KonbiniPayments: Hashable, Sendable, JSON.Coded {
        public var additionalMaterial: String?
        public var support: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.KonbiniPayments.Support?

        public init(additionalMaterial: String? = nil, support: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.KonbiniPayments.Support? = nil) {
            self.additionalMaterial = additionalMaterial
            self.support = support
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaypayPayments: Hashable, Sendable, JSON.Coded {
        public var additionalFiles: [String]?
        public var goodsType: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.PaypayPayments.GoodsType?
        public var site: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.PaypayPayments.Site?
        public var specifiedCommercialTransactionsActUrl: String?

        public init(
            additionalFiles: [String]? = nil,
            goodsType: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.PaypayPayments.GoodsType? = nil,
            site: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.PaypayPayments.Site? = nil,
            specifiedCommercialTransactionsActUrl: String? = nil
        ) {
            self.additionalFiles = additionalFiles
            self.goodsType = goodsType
            self.site = site
            self.specifiedCommercialTransactionsActUrl = specifiedCommercialTransactionsActUrl
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptStatementDescriptor: Hashable, Sendable, JSON.Coded {
        public var kana: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.ScriptStatementDescriptor.Kana?
        public var kanji: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.ScriptStatementDescriptor.Kanji?

        public init(
            kana: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.ScriptStatementDescriptor.Kana? = nil,
            kanji: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.ScriptStatementDescriptor.Kanji? = nil
        ) {
            self.kana = kana
            self.kanji = kanji
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SepaDebitPayments: Hashable, Sendable, JSON.Coded {
        public var creditorId: String?

        public init(creditorId: String? = nil) {
            self.creditorId = creditorId
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatementDescriptor: Hashable, Sendable, JSON.Coded {
        public var descriptor: String?
        public var prefix: String?

        public init(descriptor: String? = nil, prefix: String? = nil) {
            self.descriptor = descriptor
            self.prefix = prefix
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Support: Hashable, Sendable, JSON.Coded {
        public var address: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Support.Address?
        public var email: String?
        public var phone: String?
        public var url: String?

        public init(address: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Support.Address? = nil, email: String? = nil, phone: String? = nil, url: String? = nil) {
            self.address = address
            self.email = email
            self.phone = phone
            self.url = url
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.BankAccounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ach: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.BankAccounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fedwire: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.BankAccounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fps: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.BankAccounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Local: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.BankAccounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rtp: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.BankAccounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sepa: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.BankAccounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SepaInstant: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.BankAccounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SwiftValue: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.StripeBalance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StripeTransfers: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccounts: Hashable, Sendable, JSON.Coded {
        public var ach: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.BankAccounts.Ach?
        public var fedwire: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.BankAccounts.Fedwire?
        public var fps: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.BankAccounts.Fps?
        public var local: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.BankAccounts.Local?
        public var rtp: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.BankAccounts.Rtp?
        public var sepa: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.BankAccounts.Sepa?
        public var sepaInstant: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.BankAccounts.SepaInstant?
        public var swift: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.BankAccounts.SwiftValue?

        public init(
            ach: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.BankAccounts.Ach? = nil,
            fedwire: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.BankAccounts.Fedwire? = nil,
            fps: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.BankAccounts.Fps? = nil,
            local: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.BankAccounts.Local? = nil,
            rtp: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.BankAccounts.Rtp? = nil,
            sepa: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.BankAccounts.Sepa? = nil,
            sepaInstant: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.BankAccounts.SepaInstant? = nil,
            swift: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.BankAccounts.SwiftValue? = nil
        ) {
            self.ach = ach
            self.fedwire = fedwire
            self.fps = fps
            self.local = local
            self.rtp = rtp
            self.sepa = sepa
            self.sepaInstant = sepaInstant
            self.swift = swift
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cards: Hashable, Sendable, JSON.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StripeBalance: Hashable, Sendable, JSON.Coded {
        public var stripeTransfers: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.StripeBalance.StripeTransfers?

        public init(stripeTransfers: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.StripeBalance.StripeTransfers? = nil) {
            self.stripeTransfers = stripeTransfers
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capabilities: Hashable, Sendable, JSON.Coded {
        public var bankAccounts: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.BankAccounts?
        public var cards: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.Cards?
        public var stripeBalance: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.StripeBalance?

        public init(
            bankAccounts: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.BankAccounts? = nil,
            cards: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.Cards? = nil,
            stripeBalance: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities.StripeBalance? = nil
        ) {
            self.bankAccounts = bankAccounts
            self.cards = cards
            self.stripeBalance = stripeBalance
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Customer: Hashable, Sendable, JSON.Coded {
        public var applied: Bool?
        public var automaticIndirectTax: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.AutomaticIndirectTax?
        public var billing: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.Billing?
        public var capabilities: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.Capabilities?
        public var shipping: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.Shipping?
        public var testClock: String?

        public init(
            applied: Bool? = nil,
            automaticIndirectTax: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.AutomaticIndirectTax? = nil,
            billing: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.Billing? = nil,
            capabilities: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.Capabilities? = nil,
            shipping: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer.Shipping? = nil,
            testClock: String? = nil
        ) {
            self.applied = applied
            self.automaticIndirectTax = automaticIndirectTax
            self.billing = billing
            self.capabilities = capabilities
            self.shipping = shipping
            self.testClock = testClock
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Merchant: Hashable, Sendable, JSON.Coded {
        public var applied: Bool?
        public var bacsDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.BacsDebitPayments?
        public var branding: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Branding?
        public var capabilities: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities?
        public var cardPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.CardPayments?
        public var konbiniPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.KonbiniPayments?
        public var mcc: String?
        public var paypayPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.PaypayPayments?
        public var scriptStatementDescriptor: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.ScriptStatementDescriptor?
        public var sepaDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.SepaDebitPayments?
        public var statementDescriptor: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.StatementDescriptor?
        public var support: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Support?

        @inline(never)
        public init(
            applied: Bool? = nil,
            bacsDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.BacsDebitPayments? = nil,
            branding: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Branding? = nil,
            capabilities: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Capabilities? = nil,
            cardPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.CardPayments? = nil,
            konbiniPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.KonbiniPayments? = nil,
            mcc: String? = nil,
            paypayPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.PaypayPayments? = nil,
            scriptStatementDescriptor: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.ScriptStatementDescriptor? = nil,
            sepaDebitPayments: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.SepaDebitPayments? = nil,
            statementDescriptor: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.StatementDescriptor? = nil,
            support: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant.Support? = nil
        ) {
            self.applied = applied
            self.bacsDebitPayments = bacsDebitPayments
            self.branding = branding
            self.capabilities = capabilities
            self.cardPayments = cardPayments
            self.konbiniPayments = konbiniPayments
            self.mcc = mcc
            self.paypayPayments = paypayPayments
            self.scriptStatementDescriptor = scriptStatementDescriptor
            self.sepaDebitPayments = sepaDebitPayments
            self.statementDescriptor = statementDescriptor
            self.support = support
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recipient: Hashable, Sendable, JSON.Coded {
        public var applied: Bool?
        public var capabilities: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities?

        public init(applied: Bool? = nil, capabilities: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient.Capabilities? = nil) {
            self.applied = applied
            self.capabilities = capabilities
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Dashboard {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "express": .express
            case "full": .full
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .express: "express"
        case .full: "full"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Defaults.Locales {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ar-SA": .arSa
            case "bg": .bg
            case "bg-BG": .bgBg
            case "cs": .cs
            case "cs-CZ": .csCz
            case "da": .da
            case "da-DK": .daDk
            case "de": .de
            case "de-DE": .deDe
            case "el": .el
            case "el-GR": .elGr
            case "en": .en
            case "en-AU": .enAu
            case "en-CA": .enCa
            case "en-GB": .enGb
            case "en-IE": .enIe
            case "en-IN": .enIn
            case "en-NZ": .enNz
            case "en-SG": .enSg
            case "en-US": .enUs
            case "es": .es
            case "es-419": .es419
            case "es-ES": .esEs
            case "et": .et
            case "et-EE": .etEe
            case "fi": .fi
            case "fil": .fil
            case "fil-PH": .filPh
            case "fi-FI": .fiFi
            case "fr": .fr
            case "fr-CA": .frCa
            case "fr-FR": .frFr
            case "he-IL": .heIl
            case "hr": .hr
            case "hr-HR": .hrHr
            case "hu": .hu
            case "hu-HU": .huHu
            case "id": .id
            case "id-ID": .idId
            case "it": .it
            case "it-IT": .itIt
            case "ja": .ja
            case "ja-JP": .jaJp
            case "ko": .ko
            case "ko-KR": .koKr
            case "lt": .lt
            case "lt-LT": .ltLt
            case "lv": .lv
            case "lv-LV": .lvLv
            case "ms": .ms
            case "ms-MY": .msMy
            case "mt": .mt
            case "mt-MT": .mtMt
            case "nb": .nb
            case "nb-NO": .nbNo
            case "nl": .nl
            case "nl-NL": .nlNl
            case "pl": .pl
            case "pl-PL": .plPl
            case "pt": .pt
            case "pt-BR": .ptBr
            case "pt-PT": .ptPt
            case "ro": .ro
            case "ro-RO": .roRo
            case "ru": .ru
            case "ru-RU": .ruRu
            case "sk": .sk
            case "sk-SK": .skSk
            case "sl": .sl
            case "sl-SI": .slSi
            case "sv": .sv
            case "sv-SE": .svSe
            case "th": .th
            case "th-TH": .thTh
            case "tr": .tr
            case "tr-TR": .trTr
            case "vi": .vi
            case "vi-VN": .viVn
            case "zh": .zh
            case "zh-Hans": .zhHans
            case "zh-Hant-HK": .zhHantHk
            case "zh-Hant-TW": .zhHantTw
            case "zh-HK": .zhHk
            case "zh-TW": .zhTw
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .arSa: "ar-SA"
        case .bg: "bg"
        case .bgBg: "bg-BG"
        case .cs: "cs"
        case .csCz: "cs-CZ"
        case .da: "da"
        case .daDk: "da-DK"
        case .de: "de"
        case .deDe: "de-DE"
        case .el: "el"
        case .elGr: "el-GR"
        case .en: "en"
        case .enAu: "en-AU"
        case .enCa: "en-CA"
        case .enGb: "en-GB"
        case .enIe: "en-IE"
        case .enIn: "en-IN"
        case .enNz: "en-NZ"
        case .enSg: "en-SG"
        case .enUs: "en-US"
        case .es: "es"
        case .es419: "es-419"
        case .esEs: "es-ES"
        case .et: "et"
        case .etEe: "et-EE"
        case .fi: "fi"
        case .fil: "fil"
        case .filPh: "fil-PH"
        case .fiFi: "fi-FI"
        case .fr: "fr"
        case .frCa: "fr-CA"
        case .frFr: "fr-FR"
        case .heIl: "he-IL"
        case .hr: "hr"
        case .hrHr: "hr-HR"
        case .hu: "hu"
        case .huHu: "hu-HU"
        case .id: "id"
        case .idId: "id-ID"
        case .it: "it"
        case .itIt: "it-IT"
        case .ja: "ja"
        case .jaJp: "ja-JP"
        case .ko: "ko"
        case .koKr: "ko-KR"
        case .lt: "lt"
        case .ltLt: "lt-LT"
        case .lv: "lv"
        case .lvLv: "lv-LV"
        case .ms: "ms"
        case .msMy: "ms-MY"
        case .mt: "mt"
        case .mtMt: "mt-MT"
        case .nb: "nb"
        case .nbNo: "nb-NO"
        case .nl: "nl"
        case .nlNl: "nl-NL"
        case .pl: "pl"
        case .plPl: "pl-PL"
        case .pt: "pt"
        case .ptBr: "pt-BR"
        case .ptPt: "pt-PT"
        case .ro: "ro"
        case .roRo: "ro-RO"
        case .ru: "ru"
        case .ruRu: "ru-RU"
        case .sk: "sk"
        case .skSk: "sk-SK"
        case .sl: "sl"
        case .slSi: "sl-SI"
        case .sv: "sv"
        case .svSe: "sv-SE"
        case .th: "th"
        case .thTh: "th-TH"
        case .tr: "tr"
        case .trTr: "tr-TR"
        case .vi: "vi"
        case .viVn: "vi-VN"
        case .zh: "zh"
        case .zhHans: "zh-Hans"
        case .zhHantHk: "zh-Hant-HK"
        case .zhHantTw: "zh-Hant-TW"
        case .zhHk: "zh-HK"
        case .zhTw: "zh-TW"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Defaults.Responsibilities.FeesCollector {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "application": .application
            case "application_custom": .applicationCustom
            case "application_express": .applicationExpress
            case "stripe": .stripe
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .application: "application"
        case .applicationCustom: "application_custom"
        case .applicationExpress: "application_express"
        case .stripe: "stripe"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Defaults.Responsibilities.LossesCollector {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "application": .application
            case "stripe": .stripe
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .application: "application"
        case .stripe: "stripe"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Defaults.Responsibilities {
    public enum FeesCollector: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case application
        case applicationCustom
        case applicationExpress
        case stripe
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Defaults.Responsibilities {
    public enum LossesCollector: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case application
        case stripe
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Defaults {
    public enum Locales: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arSa
        case bg
        case bgBg
        case cs
        case csCz
        case da
        case daDk
        case de
        case deDe
        case el
        case elGr
        case en
        case enAu
        case enCa
        case enGb
        case enIe
        case enIn
        case enNz
        case enSg
        case enUs
        case es
        case es419
        case esEs
        case et
        case etEe
        case fi
        case fil
        case filPh
        case fiFi
        case fr
        case frCa
        case frFr
        case heIl
        case hr
        case hrHr
        case hu
        case huHu
        case id
        case idId
        case it
        case itIt
        case ja
        case jaJp
        case ko
        case koKr
        case lt
        case ltLt
        case lv
        case lvLv
        case ms
        case msMy
        case mt
        case mtMt
        case nb
        case nbNo
        case nl
        case nlNl
        case pl
        case plPl
        case pt
        case ptBr
        case ptPt
        case ro
        case roRo
        case ru
        case ruRu
        case sk
        case skSk
        case sl
        case slSi
        case sv
        case svSe
        case th
        case thTh
        case tr
        case trTr
        case vi
        case viVn
        case zh
        case zhHans
        case zhHantHk
        case zhHantTw
        case zhHk
        case zhTw
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Defaults {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Profile: Hashable, Sendable, JSON.Coded {
        public var businessUrl: String?
        public var doingBusinessAs: String?
        public var productDescription: String?

        public init(businessUrl: String? = nil, doingBusinessAs: String? = nil, productDescription: String? = nil) {
            self.businessUrl = businessUrl
            self.doingBusinessAs = doingBusinessAs
            self.productDescription = productDescription
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Defaults {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Responsibilities: Hashable, Sendable, JSON.Coded {
        public var feesCollector: StripeContracts1.V2.Core.Accounts.Request.Update.Defaults.Responsibilities.FeesCollector
        public var lossesCollector: StripeContracts1.V2.Core.Accounts.Request.Update.Defaults.Responsibilities.LossesCollector

        public init(
            feesCollector: StripeContracts1.V2.Core.Accounts.Request.Update.Defaults.Responsibilities.FeesCollector,
            lossesCollector: StripeContracts1.V2.Core.Accounts.Request.Update.Defaults.Responsibilities.LossesCollector
        ) {
            self.feesCollector = feesCollector
            self.lossesCollector = lossesCollector
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Attestations.PersonsProvided.OwnershipExemptionReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "qualified_entity_exceeds_ownership_threshold": .qualifiedEntityExceedsOwnershipThreshold
            case "qualifies_as_financial_institution": .qualifiesAsFinancialInstitution
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .qualifiedEntityExceedsOwnershipThreshold: "qualified_entity_exceeds_ownership_threshold"
        case .qualifiesAsFinancialInstitution: "qualifies_as_financial_institution"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Attestations.PersonsProvided {
    public enum OwnershipExemptionReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case qualifiedEntityExceedsOwnershipThreshold
        case qualifiesAsFinancialInstitution
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Attestations.TermsOfService {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Account: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ip: String?
        public var userAgent: String?

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, ip: String? = nil, userAgent: String? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Attestations.TermsOfService {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CryptoMoneyManager: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ip: String?
        public var userAgent: String?

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, ip: String? = nil, userAgent: String? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Attestations.TermsOfService {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MoneyManager: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ip: String?
        public var userAgent: String?

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, ip: String? = nil, userAgent: String? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Attestations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectorshipDeclaration: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ip: String?
        public var userAgent: String?

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, ip: String? = nil, userAgent: String? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Attestations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipDeclaration: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ip: String?
        public var userAgent: String?

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, ip: String? = nil, userAgent: String? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Attestations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersonsProvided: Hashable, Sendable, JSON.Coded {
        public var directors: Bool?
        public var executives: Bool?
        public var owners: Bool?
        public var ownershipExemptionReason: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Attestations.PersonsProvided.OwnershipExemptionReason?

        public init(
            directors: Bool? = nil,
            executives: Bool? = nil,
            owners: Bool? = nil,
            ownershipExemptionReason: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Attestations.PersonsProvided.OwnershipExemptionReason? = nil
        ) {
            self.directors = directors
            self.executives = executives
            self.owners = owners
            self.ownershipExemptionReason = ownershipExemptionReason
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Attestations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepresentativeDeclaration: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ip: String?
        public var userAgent: String?

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, ip: String? = nil, userAgent: String? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Attestations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TermsOfService: Hashable, Sendable, JSON.Coded {
        public var account: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Attestations.TermsOfService.Account?
        public var cryptoMoneyManager: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Attestations.TermsOfService.CryptoMoneyManager?
        public var moneyManager: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Attestations.TermsOfService.MoneyManager?

        public init(
            account: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Attestations.TermsOfService.Account? = nil,
            cryptoMoneyManager: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Attestations.TermsOfService.CryptoMoneyManager? = nil,
            moneyManager: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Attestations.TermsOfService.MoneyManager? = nil
        ) {
            self.account = account
            self.cryptoMoneyManager = cryptoMoneyManager
            self.moneyManager = moneyManager
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.AdditionalAddresses.Purpose {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "administrative": .administrative
            case "principal_place_of_business": .principalPlaceOfBusiness
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .administrative: "administrative"
        case .principalPlaceOfBusiness: "principal_place_of_business"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.AdditionalAddresses {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case administrative
        case principalPlaceOfBusiness
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.AnnualRevenue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Amount: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var value: Int64

        public init(currency: String, value: Int64) {
            self.currency = currency
            self.value = value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.BankAccountOwnershipVerification.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.BankAccountOwnershipVerification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.CompanyLicense.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.CompanyLicense {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.CompanyMemorandumOfAssociation.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.CompanyMemorandumOfAssociation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.CompanyMinisterialDecree.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.CompanyMinisterialDecree {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.CompanyRegistrationVerification.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.CompanyRegistrationVerification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.CompanyTaxIdVerification.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.CompanyTaxIdVerification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.PrimaryVerification.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.PrimaryVerification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FrontBack: Hashable, Sendable, JSON.Coded {
        public var back: String?
        public var front: String?

        public init(back: String? = nil, front: String? = nil) {
            self.back = back
            self.front = front
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.PrimaryVerification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case frontBack = "front_back"
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.ProofOfAddress.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.ProofOfAddress {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.ProofOfRegistration.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.ProofOfRegistration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Signer: Hashable, Sendable, JSON.Coded {
        public var person: String

        public init(person: String) {
            self.person = person
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.ProofOfRegistration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Signer: Hashable, Sendable, JSON.Coded {
        public var person: String

        public init(person: String) {
            self.person = person
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccountOwnershipVerification: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.BankAccountOwnershipVerification.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.BankAccountOwnershipVerification.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyLicense: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.CompanyLicense.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.CompanyLicense.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyMemorandumOfAssociation: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.CompanyMemorandumOfAssociation.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.CompanyMemorandumOfAssociation.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyMinisterialDecree: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.CompanyMinisterialDecree.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.CompanyMinisterialDecree.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyRegistrationVerification: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.CompanyRegistrationVerification.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.CompanyRegistrationVerification.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyTaxIdVerification: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.CompanyTaxIdVerification.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.CompanyTaxIdVerification.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrimaryVerification: Hashable, Sendable, JSON.Coded {
        public var frontBack: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.PrimaryVerification.FrontBack
        public let type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.PrimaryVerification.TypeValue

        public init(frontBack: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.PrimaryVerification.FrontBack) {
            self.frontBack = frontBack
            self.type = .frontBack
        }

        private init(
            frontBack: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.PrimaryVerification.FrontBack,
            type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.PrimaryVerification.TypeValue
        ) {
            self.frontBack = frontBack
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProofOfAddress: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.ProofOfAddress.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.ProofOfAddress.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProofOfRegistration: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.ProofOfRegistration.TypeValue
        public var signer: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.ProofOfRegistration.Signer?

        public init(files: [String], signer: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.ProofOfRegistration.Signer? = nil) {
            self.files = files
            self.signer = signer
            self.type = .files
        }

        private init(
            files: [String],
            type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.ProofOfRegistration.TypeValue,
            signer: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.ProofOfRegistration.Signer?
        ) {
            self.files = files
            self.type = type
            self.signer = signer
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProofOfUltimateBeneficialOwnership: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership.TypeValue
        public var signer: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership.Signer?

        public init(files: [String], signer: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership.Signer? = nil) {
            self.files = files
            self.signer = signer
            self.type = .files
        }

        private init(
            files: [String],
            type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership.TypeValue,
            signer: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership.Signer?
        ) {
            self.files = files
            self.type = type
            self.signer = signer
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.IdNumbers.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ae_crn": .aeCrn
            case "ae_vat": .aeVat
            case "ao_nif": .aoNif
            case "ar_cuit": .arCuit
            case "at_fn": .atFn
            case "at_stn": .atStn
            case "at_vat": .atVat
            case "au_abn": .auAbn
            case "au_acn": .auAcn
            case "au_in": .auIn
            case "az_tin": .azTin
            case "bd_etin": .bdEtin
            case "be_cbe": .beCbe
            case "be_vat": .beVat
            case "bg_uic": .bgUic
            case "bg_vat": .bgVat
            case "br_cnpj": .brCnpj
            case "ca_cn": .caCn
            case "ca_crarr": .caCrarr
            case "ca_gst_hst": .caGstHst
            case "ca_neq": .caNeq
            case "ca_rid": .caRid
            case "ch_chid": .chChid
            case "ch_uid": .chUid
            case "cr_cpj": .crCpj
            case "cr_nite": .crNite
            case "cy_he": .cyHe
            case "cy_tic": .cyTic
            case "cy_vat": .cyVat
            case "cz_ico": .czIco
            case "cz_vat": .czVat
            case "de_hrn": .deHrn
            case "de_stn": .deStn
            case "de_vat": .deVat
            case "dk_cvr": .dkCvr
            case "dk_vat": .dkVat
            case "do_rcn": .doRcn
            case "ee_rk": .eeRk
            case "ee_vat": .eeVat
            case "es_cif": .esCif
            case "es_vat": .esVat
            case "fi_vat": .fiVat
            case "fi_yt": .fiYt
            case "fr_rna": .frRna
            case "fr_siren": .frSiren
            case "fr_vat": .frVat
            case "gb_crn": .gbCrn
            case "gb_vat": .gbVat
            case "gi_crn": .giCrn
            case "gr_afm": .grAfm
            case "gr_gemi": .grGemi
            case "gr_vat": .grVat
            case "gt_nit": .gtNit
            case "hk_br": .hkBr
            case "hk_cr": .hkCr
            case "hr_mbs": .hrMbs
            case "hr_oib": .hrOib
            case "hr_vat": .hrVat
            case "hu_cjs": .huCjs
            case "hu_tin": .huTin
            case "hu_vat": .huVat
            case "ie_crn": .ieCrn
            case "ie_trn": .ieTrn
            case "ie_vat": .ieVat
            case "it_rea": .itRea
            case "it_vat": .itVat
            case "jp_cn": .jpCn
            case "kz_bin": .kzBin
            case "li_uid": .liUid
            case "lt_ccrn": .ltCcrn
            case "lt_vat": .ltVat
            case "lu_nif": .luNif
            case "lu_rcs": .luRcs
            case "lu_vat": .luVat
            case "lv_urn": .lvUrn
            case "lv_vat": .lvVat
            case "mt_crn": .mtCrn
            case "mt_tin": .mtTin
            case "mt_vat": .mtVat
            case "mx_rfc": .mxRfc
            case "my_brn": .myBrn
            case "my_coid": .myCoid
            case "my_itn": .myItn
            case "my_sst": .mySst
            case "mz_nuit": .mzNuit
            case "nl_kvk": .nlKvk
            case "nl_rsin": .nlRsin
            case "nl_vat": .nlVat
            case "no_orgnr": .noOrgnr
            case "nz_bn": .nzBn
            case "nz_ird": .nzIrd
            case "pe_ruc": .peRuc
            case "pk_ntn": .pkNtn
            case "pl_nip": .plNip
            case "pl_regon": .plRegon
            case "pl_vat": .plVat
            case "pt_vat": .ptVat
            case "ro_cui": .roCui
            case "ro_orc": .roOrc
            case "ro_vat": .roVat
            case "sa_crn": .saCrn
            case "sa_tin": .saTin
            case "se_orgnr": .seOrgnr
            case "se_vat": .seVat
            case "sg_uen": .sgUen
            case "si_msp": .siMsp
            case "si_tin": .siTin
            case "si_vat": .siVat
            case "sk_dic": .skDic
            case "sk_ico": .skIco
            case "sk_vat": .skVat
            case "th_crn": .thCrn
            case "th_prn": .thPrn
            case "th_tin": .thTin
            case "us_ein": .usEin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aeCrn: "ae_crn"
        case .aeVat: "ae_vat"
        case .aoNif: "ao_nif"
        case .arCuit: "ar_cuit"
        case .atFn: "at_fn"
        case .atStn: "at_stn"
        case .atVat: "at_vat"
        case .auAbn: "au_abn"
        case .auAcn: "au_acn"
        case .auIn: "au_in"
        case .azTin: "az_tin"
        case .bdEtin: "bd_etin"
        case .beCbe: "be_cbe"
        case .beVat: "be_vat"
        case .bgUic: "bg_uic"
        case .bgVat: "bg_vat"
        case .brCnpj: "br_cnpj"
        case .caCn: "ca_cn"
        case .caCrarr: "ca_crarr"
        case .caGstHst: "ca_gst_hst"
        case .caNeq: "ca_neq"
        case .caRid: "ca_rid"
        case .chChid: "ch_chid"
        case .chUid: "ch_uid"
        case .crCpj: "cr_cpj"
        case .crNite: "cr_nite"
        case .cyHe: "cy_he"
        case .cyTic: "cy_tic"
        case .cyVat: "cy_vat"
        case .czIco: "cz_ico"
        case .czVat: "cz_vat"
        case .deHrn: "de_hrn"
        case .deStn: "de_stn"
        case .deVat: "de_vat"
        case .dkCvr: "dk_cvr"
        case .dkVat: "dk_vat"
        case .doRcn: "do_rcn"
        case .eeRk: "ee_rk"
        case .eeVat: "ee_vat"
        case .esCif: "es_cif"
        case .esVat: "es_vat"
        case .fiVat: "fi_vat"
        case .fiYt: "fi_yt"
        case .frRna: "fr_rna"
        case .frSiren: "fr_siren"
        case .frVat: "fr_vat"
        case .gbCrn: "gb_crn"
        case .gbVat: "gb_vat"
        case .giCrn: "gi_crn"
        case .grAfm: "gr_afm"
        case .grGemi: "gr_gemi"
        case .grVat: "gr_vat"
        case .gtNit: "gt_nit"
        case .hkBr: "hk_br"
        case .hkCr: "hk_cr"
        case .hrMbs: "hr_mbs"
        case .hrOib: "hr_oib"
        case .hrVat: "hr_vat"
        case .huCjs: "hu_cjs"
        case .huTin: "hu_tin"
        case .huVat: "hu_vat"
        case .ieCrn: "ie_crn"
        case .ieTrn: "ie_trn"
        case .ieVat: "ie_vat"
        case .itRea: "it_rea"
        case .itVat: "it_vat"
        case .jpCn: "jp_cn"
        case .kzBin: "kz_bin"
        case .liUid: "li_uid"
        case .ltCcrn: "lt_ccrn"
        case .ltVat: "lt_vat"
        case .luNif: "lu_nif"
        case .luRcs: "lu_rcs"
        case .luVat: "lu_vat"
        case .lvUrn: "lv_urn"
        case .lvVat: "lv_vat"
        case .mtCrn: "mt_crn"
        case .mtTin: "mt_tin"
        case .mtVat: "mt_vat"
        case .mxRfc: "mx_rfc"
        case .myBrn: "my_brn"
        case .myCoid: "my_coid"
        case .myItn: "my_itn"
        case .mySst: "my_sst"
        case .mzNuit: "mz_nuit"
        case .nlKvk: "nl_kvk"
        case .nlRsin: "nl_rsin"
        case .nlVat: "nl_vat"
        case .noOrgnr: "no_orgnr"
        case .nzBn: "nz_bn"
        case .nzIrd: "nz_ird"
        case .peRuc: "pe_ruc"
        case .pkNtn: "pk_ntn"
        case .plNip: "pl_nip"
        case .plRegon: "pl_regon"
        case .plVat: "pl_vat"
        case .ptVat: "pt_vat"
        case .roCui: "ro_cui"
        case .roOrc: "ro_orc"
        case .roVat: "ro_vat"
        case .saCrn: "sa_crn"
        case .saTin: "sa_tin"
        case .seOrgnr: "se_orgnr"
        case .seVat: "se_vat"
        case .sgUen: "sg_uen"
        case .siMsp: "si_msp"
        case .siTin: "si_tin"
        case .siVat: "si_vat"
        case .skDic: "sk_dic"
        case .skIco: "sk_ico"
        case .skVat: "sk_vat"
        case .thCrn: "th_crn"
        case .thPrn: "th_prn"
        case .thTin: "th_tin"
        case .usEin: "us_ein"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.IdNumbers {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aeCrn
        case aeVat
        case aoNif
        case arCuit
        case atFn
        case atStn
        case atVat
        case auAbn
        case auAcn
        case auIn
        case azTin
        case bdEtin
        case beCbe
        case beVat
        case bgUic
        case bgVat
        case brCnpj
        case caCn
        case caCrarr
        case caGstHst
        case caNeq
        case caRid
        case chChid
        case chUid
        case crCpj
        case crNite
        case cyHe
        case cyTic
        case cyVat
        case czIco
        case czVat
        case deHrn
        case deStn
        case deVat
        case dkCvr
        case dkVat
        case doRcn
        case eeRk
        case eeVat
        case esCif
        case esVat
        case fiVat
        case fiYt
        case frRna
        case frSiren
        case frVat
        case gbCrn
        case gbVat
        case giCrn
        case grAfm
        case grGemi
        case grVat
        case gtNit
        case hkBr
        case hkCr
        case hrMbs
        case hrOib
        case hrVat
        case huCjs
        case huTin
        case huVat
        case ieCrn
        case ieTrn
        case ieVat
        case itRea
        case itVat
        case jpCn
        case kzBin
        case liUid
        case ltCcrn
        case ltVat
        case luNif
        case luRcs
        case luVat
        case lvUrn
        case lvVat
        case mtCrn
        case mtTin
        case mtVat
        case mxRfc
        case myBrn
        case myCoid
        case myItn
        case mySst
        case mzNuit
        case nlKvk
        case nlRsin
        case nlVat
        case noOrgnr
        case nzBn
        case nzIrd
        case peRuc
        case pkNtn
        case plNip
        case plRegon
        case plVat
        case ptVat
        case roCui
        case roOrc
        case roVat
        case saCrn
        case saTin
        case seOrgnr
        case seVat
        case sgUen
        case siMsp
        case siTin
        case siVat
        case skDic
        case skIco
        case skVat
        case thCrn
        case thPrn
        case thTin
        case usEin
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.MonthlyEstimatedRevenue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Amount: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var value: Int64

        public init(currency: String, value: Int64) {
            self.currency = currency
            self.value = value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.ScriptAddresses {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kana: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.ScriptAddresses {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kanji: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.ScriptNames {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kana: Hashable, Sendable, JSON.Coded {
        public var registeredName: String?

        public init(registeredName: String? = nil) {
            self.registeredName = registeredName
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.ScriptNames {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kanji: Hashable, Sendable, JSON.Coded {
        public var registeredName: String?

        public init(registeredName: String? = nil) {
            self.registeredName = registeredName
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Structure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cooperative": .cooperative
            case "free_zone_establishment": .freeZoneEstablishment
            case "free_zone_llc": .freeZoneLlc
            case "governmental_unit": .governmentalUnit
            case "government_instrumentality": .governmentInstrumentality
            case "incorporated_association": .incorporatedAssociation
            case "incorporated_non_profit": .incorporatedNonProfit
            case "incorporated_partnership": .incorporatedPartnership
            case "limited_liability_partnership": .limitedLiabilityPartnership
            case "llc": .llc
            case "multi_member_llc": .multiMemberLlc
            case "private_company": .privateCompany
            case "private_corporation": .privateCorporation
            case "private_partnership": .privatePartnership
            case "public_company": .publicCompany
            case "public_corporation": .publicCorporation
            case "public_listed_corporation": .publicListedCorporation
            case "public_partnership": .publicPartnership
            case "registered_charity": .registeredCharity
            case "single_member_llc": .singleMemberLlc
            case "sole_establishment": .soleEstablishment
            case "sole_proprietorship": .soleProprietorship
            case "tax_exempt_government_instrumentality": .taxExemptGovernmentInstrumentality
            case "trust": .trust
            case "unincorporated_association": .unincorporatedAssociation
            case "unincorporated_non_profit": .unincorporatedNonProfit
            case "unincorporated_partnership": .unincorporatedPartnership
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cooperative: "cooperative"
        case .freeZoneEstablishment: "free_zone_establishment"
        case .freeZoneLlc: "free_zone_llc"
        case .governmentalUnit: "governmental_unit"
        case .governmentInstrumentality: "government_instrumentality"
        case .incorporatedAssociation: "incorporated_association"
        case .incorporatedNonProfit: "incorporated_non_profit"
        case .incorporatedPartnership: "incorporated_partnership"
        case .limitedLiabilityPartnership: "limited_liability_partnership"
        case .llc: "llc"
        case .multiMemberLlc: "multi_member_llc"
        case .privateCompany: "private_company"
        case .privateCorporation: "private_corporation"
        case .privatePartnership: "private_partnership"
        case .publicCompany: "public_company"
        case .publicCorporation: "public_corporation"
        case .publicListedCorporation: "public_listed_corporation"
        case .publicPartnership: "public_partnership"
        case .registeredCharity: "registered_charity"
        case .singleMemberLlc: "single_member_llc"
        case .soleEstablishment: "sole_establishment"
        case .soleProprietorship: "sole_proprietorship"
        case .taxExemptGovernmentInstrumentality: "tax_exempt_government_instrumentality"
        case .trust: "trust"
        case .unincorporatedAssociation: "unincorporated_association"
        case .unincorporatedNonProfit: "unincorporated_non_profit"
        case .unincorporatedPartnership: "unincorporated_partnership"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalAddresses: Hashable, Sendable, JSON.Coded {
        public var purpose: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.AdditionalAddresses.Purpose
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(
            purpose: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.AdditionalAddresses.Purpose,
            city: String? = nil,
            country: String? = nil,
            line1: String? = nil,
            line2: String? = nil,
            postalCode: String? = nil,
            state: String? = nil,
            town: String? = nil
        ) {
            self.purpose = purpose
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnualRevenue: Hashable, Sendable, JSON.Coded {
        public var amount: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.AnnualRevenue.Amount?
        public var fiscalYearEnd: String?

        public init(amount: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.AnnualRevenue.Amount? = nil, fiscalYearEnd: String? = nil) {
            self.amount = amount
            self.fiscalYearEnd = fiscalYearEnd
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Documents: Hashable, Sendable, JSON.Coded {
        public var bankAccountOwnershipVerification: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.BankAccountOwnershipVerification?
        public var companyLicense: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.CompanyLicense?
        public var companyMemorandumOfAssociation: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.CompanyMemorandumOfAssociation?
        public var companyMinisterialDecree: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.CompanyMinisterialDecree?
        public var companyRegistrationVerification: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.CompanyRegistrationVerification?
        public var companyTaxIdVerification: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.CompanyTaxIdVerification?
        public var primaryVerification: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.PrimaryVerification?
        public var proofOfAddress: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.ProofOfAddress?
        public var proofOfRegistration: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.ProofOfRegistration?
        public var proofOfUltimateBeneficialOwnership: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership?

        public init(
            bankAccountOwnershipVerification: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.BankAccountOwnershipVerification? = nil,
            companyLicense: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.CompanyLicense? = nil,
            companyMemorandumOfAssociation: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.CompanyMemorandumOfAssociation? = nil,
            companyMinisterialDecree: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.CompanyMinisterialDecree? = nil,
            companyRegistrationVerification: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.CompanyRegistrationVerification? = nil,
            companyTaxIdVerification: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.CompanyTaxIdVerification? = nil,
            primaryVerification: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.PrimaryVerification? = nil,
            proofOfAddress: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.ProofOfAddress? = nil,
            proofOfRegistration: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.ProofOfRegistration? = nil,
            proofOfUltimateBeneficialOwnership: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership? = nil
        ) {
            self.bankAccountOwnershipVerification = bankAccountOwnershipVerification
            self.companyLicense = companyLicense
            self.companyMemorandumOfAssociation = companyMemorandumOfAssociation
            self.companyMinisterialDecree = companyMinisterialDecree
            self.companyRegistrationVerification = companyRegistrationVerification
            self.companyTaxIdVerification = companyTaxIdVerification
            self.primaryVerification = primaryVerification
            self.proofOfAddress = proofOfAddress
            self.proofOfRegistration = proofOfRegistration
            self.proofOfUltimateBeneficialOwnership = proofOfUltimateBeneficialOwnership
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdNumbers: Hashable, Sendable, JSON.Coded {
        public var type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.IdNumbers.TypeValue
        public var value: String
        public var registrar: String?

        public init(type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.IdNumbers.TypeValue, value: String, registrar: String? = nil) {
            self.type = type
            self.value = value
            self.registrar = registrar
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonthlyEstimatedRevenue: Hashable, Sendable, JSON.Coded {
        public var amount: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.MonthlyEstimatedRevenue.Amount?

        public init(amount: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.MonthlyEstimatedRevenue.Amount? = nil) {
            self.amount = amount
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrationDate: Hashable, Sendable, JSON.Coded {
        public var day: Int64
        public var month: Int64
        public var year: Int64

        public init(day: Int64, month: Int64, year: Int64) {
            self.day = day
            self.month = month
            self.year = year
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptAddresses: Hashable, Sendable, JSON.Coded {
        public var kana: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.ScriptAddresses.Kana?
        public var kanji: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.ScriptAddresses.Kanji?

        public init(
            kana: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.ScriptAddresses.Kana? = nil,
            kanji: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.ScriptAddresses.Kanji? = nil
        ) {
            self.kana = kana
            self.kanji = kanji
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptNames: Hashable, Sendable, JSON.Coded {
        public var kana: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.ScriptNames.Kana?
        public var kanji: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.ScriptNames.Kanji?

        public init(
            kana: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.ScriptNames.Kana? = nil,
            kanji: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.ScriptNames.Kanji? = nil
        ) {
            self.kana = kana
            self.kanji = kanji
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails {
    public enum Structure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cooperative
        case freeZoneEstablishment
        case freeZoneLlc
        case governmentalUnit
        case governmentInstrumentality
        case incorporatedAssociation
        case incorporatedNonProfit
        case incorporatedPartnership
        case limitedLiabilityPartnership
        case llc
        case multiMemberLlc
        case privateCompany
        case privateCorporation
        case privatePartnership
        case publicCompany
        case publicCorporation
        case publicListedCorporation
        case publicPartnership
        case registeredCharity
        case singleMemberLlc
        case soleEstablishment
        case soleProprietorship
        case taxExemptGovernmentInstrumentality
        case trust
        case unincorporatedAssociation
        case unincorporatedNonProfit
        case unincorporatedPartnership
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "company": .company
            case "government_entity": .governmentEntity
            case "individual": .individual
            case "non_profit": .nonProfit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .company: "company"
        case .governmentEntity: "government_entity"
        case .individual: "individual"
        case .nonProfit: "non_profit"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.AdditionalAddresses.Purpose {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.AdditionalAddresses {
    public enum Purpose: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case registered
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.AdditionalNames.Purpose {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "alias": .alias
            case "maiden": .maiden
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .alias: "alias"
        case .maiden: "maiden"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.AdditionalNames {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alias
        case maiden
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.CompanyAuthorization.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.CompanyAuthorization {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.Passport.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.Passport {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.PrimaryVerification.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.PrimaryVerification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FrontBack: Hashable, Sendable, JSON.Coded {
        public var back: String?
        public var front: String?

        public init(back: String? = nil, front: String? = nil) {
            self.back = back
            self.front = front
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.PrimaryVerification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case frontBack = "front_back"
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.SecondaryVerification.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.SecondaryVerification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FrontBack: Hashable, Sendable, JSON.Coded {
        public var back: String?
        public var front: String?

        public init(back: String? = nil, front: String? = nil) {
            self.back = back
            self.front = front
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.SecondaryVerification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case frontBack = "front_back"
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.Visa.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.Visa {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyAuthorization: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.CompanyAuthorization.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.CompanyAuthorization.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Passport: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.Passport.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.Passport.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrimaryVerification: Hashable, Sendable, JSON.Coded {
        public var frontBack: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.PrimaryVerification.FrontBack
        public let type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.PrimaryVerification.TypeValue

        public init(frontBack: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.PrimaryVerification.FrontBack) {
            self.frontBack = frontBack
            self.type = .frontBack
        }

        private init(
            frontBack: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.PrimaryVerification.FrontBack,
            type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.PrimaryVerification.TypeValue
        ) {
            self.frontBack = frontBack
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecondaryVerification: Hashable, Sendable, JSON.Coded {
        public var frontBack: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.SecondaryVerification.FrontBack
        public let type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.SecondaryVerification.TypeValue

        public init(frontBack: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.SecondaryVerification.FrontBack) {
            self.frontBack = frontBack
            self.type = .frontBack
        }

        private init(
            frontBack: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.SecondaryVerification.FrontBack,
            type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.SecondaryVerification.TypeValue
        ) {
            self.frontBack = frontBack
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Visa: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.Visa.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.Visa.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.IdNumbers.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ae_eid": .aeEid
            case "ao_nif": .aoNif
            case "ar_cuil": .arCuil
            case "ar_dni": .arDni
            case "at_stn": .atStn
            case "az_tin": .azTin
            case "bd_brc": .bdBrc
            case "bd_etin": .bdEtin
            case "bd_nid": .bdNid
            case "be_nrn": .beNrn
            case "bg_ucn": .bgUcn
            case "bn_nric": .bnNric
            case "br_cpf": .brCpf
            case "ca_sin": .caSin
            case "ch_oasi": .chOasi
            case "cl_rut": .clRut
            case "cn_pp": .cnPp
            case "co_nuip": .coNuip
            case "cr_ci": .crCi
            case "cr_cpf": .crCpf
            case "cr_dimex": .crDimex
            case "cr_nite": .crNite
            case "cy_tic": .cyTic
            case "cz_rc": .czRc
            case "de_stn": .deStn
            case "dk_cpr": .dkCpr
            case "do_cie": .doCie
            case "do_rcn": .doRcn
            case "ec_ci": .ecCi
            case "ee_ik": .eeIk
            case "es_nif": .esNif
            case "fi_hetu": .fiHetu
            case "fr_nir": .frNir
            case "gb_nino": .gbNino
            case "gr_afm": .grAfm
            case "gt_nit": .gtNit
            case "hk_id": .hkId
            case "hr_oib": .hrOib
            case "hu_ad": .huAd
            case "id_nik": .idNik
            case "ie_ppsn": .iePpsn
            case "is_kt": .isKt
            case "it_cf": .itCf
            case "jp_inc": .jpInc
            case "ke_pin": .kePin
            case "kz_iin": .kzIin
            case "li_peid": .liPeid
            case "lt_ak": .ltAk
            case "lu_nif": .luNif
            case "lv_pk": .lvPk
            case "mx_rfc": .mxRfc
            case "my_nric": .myNric
            case "mz_nuit": .mzNuit
            case "ng_nin": .ngNin
            case "nl_bsn": .nlBsn
            case "no_nin": .noNin
            case "nz_ird": .nzIrd
            case "pe_dni": .peDni
            case "pk_cnic": .pkCnic
            case "pk_snic": .pkSnic
            case "pl_pesel": .plPesel
            case "pt_nif": .ptNif
            case "ro_cnp": .roCnp
            case "rs_jmbg": .rsJmbg
            case "sa_tin": .saTin
            case "se_pin": .sePin
            case "sg_fin": .sgFin
            case "sg_nric": .sgNric
            case "sk_dic": .skDic
            case "th_lc": .thLc
            case "th_pin": .thPin
            case "tr_tin": .trTin
            case "us_itin": .usItin
            case "us_itin_last_4": .usItinLast4
            case "us_ssn": .usSsn
            case "us_ssn_last_4": .usSsnLast4
            case "uy_dni": .uyDni
            case "za_id": .zaId
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aeEid: "ae_eid"
        case .aoNif: "ao_nif"
        case .arCuil: "ar_cuil"
        case .arDni: "ar_dni"
        case .atStn: "at_stn"
        case .azTin: "az_tin"
        case .bdBrc: "bd_brc"
        case .bdEtin: "bd_etin"
        case .bdNid: "bd_nid"
        case .beNrn: "be_nrn"
        case .bgUcn: "bg_ucn"
        case .bnNric: "bn_nric"
        case .brCpf: "br_cpf"
        case .caSin: "ca_sin"
        case .chOasi: "ch_oasi"
        case .clRut: "cl_rut"
        case .cnPp: "cn_pp"
        case .coNuip: "co_nuip"
        case .crCi: "cr_ci"
        case .crCpf: "cr_cpf"
        case .crDimex: "cr_dimex"
        case .crNite: "cr_nite"
        case .cyTic: "cy_tic"
        case .czRc: "cz_rc"
        case .deStn: "de_stn"
        case .dkCpr: "dk_cpr"
        case .doCie: "do_cie"
        case .doRcn: "do_rcn"
        case .ecCi: "ec_ci"
        case .eeIk: "ee_ik"
        case .esNif: "es_nif"
        case .fiHetu: "fi_hetu"
        case .frNir: "fr_nir"
        case .gbNino: "gb_nino"
        case .grAfm: "gr_afm"
        case .gtNit: "gt_nit"
        case .hkId: "hk_id"
        case .hrOib: "hr_oib"
        case .huAd: "hu_ad"
        case .idNik: "id_nik"
        case .iePpsn: "ie_ppsn"
        case .isKt: "is_kt"
        case .itCf: "it_cf"
        case .jpInc: "jp_inc"
        case .kePin: "ke_pin"
        case .kzIin: "kz_iin"
        case .liPeid: "li_peid"
        case .ltAk: "lt_ak"
        case .luNif: "lu_nif"
        case .lvPk: "lv_pk"
        case .mxRfc: "mx_rfc"
        case .myNric: "my_nric"
        case .mzNuit: "mz_nuit"
        case .ngNin: "ng_nin"
        case .nlBsn: "nl_bsn"
        case .noNin: "no_nin"
        case .nzIrd: "nz_ird"
        case .peDni: "pe_dni"
        case .pkCnic: "pk_cnic"
        case .pkSnic: "pk_snic"
        case .plPesel: "pl_pesel"
        case .ptNif: "pt_nif"
        case .roCnp: "ro_cnp"
        case .rsJmbg: "rs_jmbg"
        case .saTin: "sa_tin"
        case .sePin: "se_pin"
        case .sgFin: "sg_fin"
        case .sgNric: "sg_nric"
        case .skDic: "sk_dic"
        case .thLc: "th_lc"
        case .thPin: "th_pin"
        case .trTin: "tr_tin"
        case .usItin: "us_itin"
        case .usItinLast4: "us_itin_last_4"
        case .usSsn: "us_ssn"
        case .usSsnLast4: "us_ssn_last_4"
        case .uyDni: "uy_dni"
        case .zaId: "za_id"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.IdNumbers {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aeEid
        case aoNif
        case arCuil
        case arDni
        case atStn
        case azTin
        case bdBrc
        case bdEtin
        case bdNid
        case beNrn
        case bgUcn
        case bnNric
        case brCpf
        case caSin
        case chOasi
        case clRut
        case cnPp
        case coNuip
        case crCi
        case crCpf
        case crDimex
        case crNite
        case cyTic
        case czRc
        case deStn
        case dkCpr
        case doCie
        case doRcn
        case ecCi
        case eeIk
        case esNif
        case fiHetu
        case frNir
        case gbNino
        case grAfm
        case gtNit
        case hkId
        case hrOib
        case huAd
        case idNik
        case iePpsn
        case isKt
        case itCf
        case jpInc
        case kePin
        case kzIin
        case liPeid
        case ltAk
        case luNif
        case lvPk
        case mxRfc
        case myNric
        case mzNuit
        case ngNin
        case nlBsn
        case noNin
        case nzIrd
        case peDni
        case pkCnic
        case pkSnic
        case plPesel
        case ptNif
        case roCnp
        case rsJmbg
        case saTin
        case sePin
        case sgFin
        case sgNric
        case skDic
        case thLc
        case thPin
        case trTin
        case usItin
        case usItinLast4
        case usSsn
        case usSsnLast4
        case uyDni
        case zaId
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.LegalGender {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "female": .female
            case "male": .male
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .female: "female"
        case .male: "male"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.PoliticalExposure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "existing": .existing
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .existing: "existing"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.ScriptAddresses {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kana: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.ScriptAddresses {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kanji: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.ScriptNames {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kana: Hashable, Sendable, JSON.Coded {
        public var givenName: String?
        public var surname: String?

        public init(givenName: String? = nil, surname: String? = nil) {
            self.givenName = givenName
            self.surname = surname
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.ScriptNames {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kanji: Hashable, Sendable, JSON.Coded {
        public var givenName: String?
        public var surname: String?

        public init(givenName: String? = nil, surname: String? = nil) {
            self.givenName = givenName
            self.surname = surname
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalAddresses: Hashable, Sendable, JSON.Coded {
        public let purpose: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.AdditionalAddresses.Purpose
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
            self.purpose = .registered
        }

        private init(
            purpose: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.AdditionalAddresses.Purpose,
            city: String?,
            country: String?,
            line1: String?,
            line2: String?,
            postalCode: String?,
            state: String?,
            town: String?
        ) {
            self.purpose = purpose
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalNames: Hashable, Sendable, JSON.Coded {
        public var purpose: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.AdditionalNames.Purpose
        public var fullName: String?
        public var givenName: String?
        public var surname: String?

        public init(purpose: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.AdditionalNames.Purpose, fullName: String? = nil, givenName: String? = nil, surname: String? = nil) {
            self.purpose = purpose
            self.fullName = fullName
            self.givenName = givenName
            self.surname = surname
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateOfBirth: Hashable, Sendable, JSON.Coded {
        public var day: Int64
        public var month: Int64
        public var year: Int64

        public init(day: Int64, month: Int64, year: Int64) {
            self.day = day
            self.month = month
            self.year = year
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Documents: Hashable, Sendable, JSON.Coded {
        public var companyAuthorization: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.CompanyAuthorization?
        public var passport: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.Passport?
        public var primaryVerification: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.PrimaryVerification?
        public var secondaryVerification: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.SecondaryVerification?
        public var visa: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.Visa?

        public init(
            companyAuthorization: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.CompanyAuthorization? = nil,
            passport: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.Passport? = nil,
            primaryVerification: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.PrimaryVerification? = nil,
            secondaryVerification: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.SecondaryVerification? = nil,
            visa: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents.Visa? = nil
        ) {
            self.companyAuthorization = companyAuthorization
            self.passport = passport
            self.primaryVerification = primaryVerification
            self.secondaryVerification = secondaryVerification
            self.visa = visa
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdNumbers: Hashable, Sendable, JSON.Coded {
        public var type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.IdNumbers.TypeValue
        public var value: String

        public init(type: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.IdNumbers.TypeValue, value: String) {
            self.type = type
            self.value = value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual {
    public enum LegalGender: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case female
        case male
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual {
    public enum PoliticalExposure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case existing
        case none
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Relationship: Hashable, Sendable, JSON.Coded {
        public var director: Bool?
        public var executive: Bool?
        public var owner: Bool?
        public var percentOwnership: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var title: String?

        public init(director: Bool? = nil, executive: Bool? = nil, owner: Bool? = nil, percentOwnership: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, title: String? = nil) {
            self.director = director
            self.executive = executive
            self.owner = owner
            self.percentOwnership = percentOwnership
            self.title = title
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptAddresses: Hashable, Sendable, JSON.Coded {
        public var kana: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.ScriptAddresses.Kana?
        public var kanji: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.ScriptAddresses.Kanji?

        public init(
            kana: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.ScriptAddresses.Kana? = nil,
            kanji: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.ScriptAddresses.Kanji? = nil
        ) {
            self.kana = kana
            self.kanji = kanji
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptNames: Hashable, Sendable, JSON.Coded {
        public var kana: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.ScriptNames.Kana?
        public var kanji: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.ScriptNames.Kanji?

        public init(
            kana: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.ScriptNames.Kana? = nil,
            kanji: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.ScriptNames.Kanji? = nil
        ) {
            self.kana = kana
            self.kanji = kanji
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attestations: Hashable, Sendable, JSON.Coded {
        public var directorshipDeclaration: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Attestations.DirectorshipDeclaration?
        public var ownershipDeclaration: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Attestations.OwnershipDeclaration?
        public var personsProvided: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Attestations.PersonsProvided?
        public var representativeDeclaration: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Attestations.RepresentativeDeclaration?
        public var termsOfService: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Attestations.TermsOfService?

        public init(
            directorshipDeclaration: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Attestations.DirectorshipDeclaration? = nil,
            ownershipDeclaration: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Attestations.OwnershipDeclaration? = nil,
            personsProvided: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Attestations.PersonsProvided? = nil,
            representativeDeclaration: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Attestations.RepresentativeDeclaration? = nil,
            termsOfService: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Attestations.TermsOfService? = nil
        ) {
            self.directorshipDeclaration = directorshipDeclaration
            self.ownershipDeclaration = ownershipDeclaration
            self.personsProvided = personsProvided
            self.representativeDeclaration = representativeDeclaration
            self.termsOfService = termsOfService
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessDetails: Hashable, Sendable, JSON.Coded {
        public var additionalAddresses: [StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.AdditionalAddresses]?
        public var address: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Address?
        public var annualRevenue: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.AnnualRevenue?
        public var documents: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents?
        public var estimatedWorkerCount: Int64?
        public var idNumbers: [StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.IdNumbers]?
        public var monthlyEstimatedRevenue: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.MonthlyEstimatedRevenue?
        public var phone: String?
        public var registeredName: String?
        public var registrationDate: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.RegistrationDate?
        public var scriptAddresses: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.ScriptAddresses?
        public var scriptNames: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.ScriptNames?
        public var structure: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Structure?

        @inline(never)
        public init(
            additionalAddresses: [StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.AdditionalAddresses]? = nil,
            address: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Address? = nil,
            annualRevenue: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.AnnualRevenue? = nil,
            documents: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Documents? = nil,
            estimatedWorkerCount: Int64? = nil,
            idNumbers: [StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.IdNumbers]? = nil,
            monthlyEstimatedRevenue: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.MonthlyEstimatedRevenue? = nil,
            phone: String? = nil,
            registeredName: String? = nil,
            registrationDate: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.RegistrationDate? = nil,
            scriptAddresses: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.ScriptAddresses? = nil,
            scriptNames: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.ScriptNames? = nil,
            structure: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails.Structure? = nil
        ) {
            self.additionalAddresses = additionalAddresses
            self.address = address
            self.annualRevenue = annualRevenue
            self.documents = documents
            self.estimatedWorkerCount = estimatedWorkerCount
            self.idNumbers = idNumbers
            self.monthlyEstimatedRevenue = monthlyEstimatedRevenue
            self.phone = phone
            self.registeredName = registeredName
            self.registrationDate = registrationDate
            self.scriptAddresses = scriptAddresses
            self.scriptNames = scriptNames
            self.structure = structure
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case company
        case governmentEntity
        case individual
        case nonProfit
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Identity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Individual: Hashable, Sendable, JSON.Coded {
        public var additionalAddresses: [StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.AdditionalAddresses]?
        public var additionalNames: [StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.AdditionalNames]?
        public var address: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Address?
        public var dateOfBirth: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.DateOfBirth?
        public var documents: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents?
        public var email: String?
        public var givenName: String?
        public var idNumbers: [StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.IdNumbers]?
        public var legalGender: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.LegalGender?
        public var metadata: [String: String]?
        public var nationalities: [String]?
        public var phone: String?
        public var politicalExposure: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.PoliticalExposure?
        public var relationship: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Relationship?
        public var scriptAddresses: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.ScriptAddresses?
        public var scriptNames: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.ScriptNames?
        public var surname: String?

        @inline(never)
        public init(
            additionalAddresses: [StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.AdditionalAddresses]? = nil,
            additionalNames: [StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.AdditionalNames]? = nil,
            address: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Address? = nil,
            dateOfBirth: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.DateOfBirth? = nil,
            documents: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Documents? = nil,
            email: String? = nil,
            givenName: String? = nil,
            idNumbers: [StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.IdNumbers]? = nil,
            legalGender: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.LegalGender? = nil,
            metadata: [String: String]? = nil,
            nationalities: [String]? = nil,
            phone: String? = nil,
            politicalExposure: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.PoliticalExposure? = nil,
            relationship: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.Relationship? = nil,
            scriptAddresses: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.ScriptAddresses? = nil,
            scriptNames: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual.ScriptNames? = nil,
            surname: String? = nil
        ) {
            self.additionalAddresses = additionalAddresses
            self.additionalNames = additionalNames
            self.address = address
            self.dateOfBirth = dateOfBirth
            self.documents = documents
            self.email = email
            self.givenName = givenName
            self.idNumbers = idNumbers
            self.legalGender = legalGender
            self.metadata = metadata
            self.nationalities = nationalities
            self.phone = phone
            self.politicalExposure = politicalExposure
            self.relationship = relationship
            self.scriptAddresses = scriptAddresses
            self.scriptNames = scriptNames
            self.surname = surname
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update.Include {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "configuration.customer": .configurationCustomer
            case "configuration.merchant": .configurationMerchant
            case "configuration.recipient": .configurationRecipient
            case "defaults": .defaults
            case "future_requirements": .futureRequirements
            case "identity": .identity
            case "requirements": .requirements
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .configurationCustomer: "configuration.customer"
        case .configurationMerchant: "configuration.merchant"
        case .configurationRecipient: "configuration.recipient"
        case .defaults: "defaults"
        case .futureRequirements: "future_requirements"
        case .identity: "identity"
        case .requirements: "requirements"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configuration: Hashable, Sendable, JSON.Coded {
        public var customer: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer?
        public var merchant: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant?
        public var recipient: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient?

        @inline(never)
        public init(
            customer: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Customer? = nil,
            merchant: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Merchant? = nil,
            recipient: StripeContracts1.V2.Core.Accounts.Request.Update.Configuration.Recipient? = nil
        ) {
            self.customer = customer
            self.merchant = merchant
            self.recipient = recipient
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update {
    public enum Dashboard: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case express
        case full
        case none
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Defaults: Hashable, Sendable, JSON.Coded {
        public var currency: String?
        public var locales: [StripeContracts1.V2.Core.Accounts.Request.Update.Defaults.Locales]?
        public var payoutMethods: [String: String]?
        public var profile: StripeContracts1.V2.Core.Accounts.Request.Update.Defaults.Profile?
        public var responsibilities: StripeContracts1.V2.Core.Accounts.Request.Update.Defaults.Responsibilities?

        public init(
            currency: String? = nil,
            locales: [StripeContracts1.V2.Core.Accounts.Request.Update.Defaults.Locales]? = nil,
            payoutMethods: [String: String]? = nil,
            profile: StripeContracts1.V2.Core.Accounts.Request.Update.Defaults.Profile? = nil,
            responsibilities: StripeContracts1.V2.Core.Accounts.Request.Update.Defaults.Responsibilities? = nil
        ) {
            self.currency = currency
            self.locales = locales
            self.payoutMethods = payoutMethods
            self.profile = profile
            self.responsibilities = responsibilities
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Identity: Hashable, Sendable, JSON.Coded {
        public var attestations: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Attestations?
        public var businessDetails: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails?
        public var country: String?
        public var entityType: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.EntityType?
        public var individual: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual?

        @inline(never)
        public init(
            attestations: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Attestations? = nil,
            businessDetails: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.BusinessDetails? = nil,
            country: String? = nil,
            entityType: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.EntityType? = nil,
            individual: StripeContracts1.V2.Core.Accounts.Request.Update.Identity.Individual? = nil
        ) {
            self.attestations = attestations
            self.businessDetails = businessDetails
            self.country = country
            self.entityType = entityType
            self.individual = individual
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Update {
    public enum Include: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case configurationCustomer
        case configurationMerchant
        case configurationRecipient
        case defaults
        case futureRequirements
        case identity
        case requirements
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.CloseHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.Core.Accounts.Request.CloseHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Close.AppliedConfigurations {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "customer": .customer
            case "merchant": .merchant
            case "recipient": .recipient
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customer: "customer"
        case .merchant: "merchant"
        case .recipient: "recipient"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Close {
    public enum AppliedConfigurations: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customer
        case merchant
        case recipient
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.RejectHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.Core.Accounts.Request.RejectHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Reject.Include {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "configuration.customer": .configurationCustomer
            case "configuration.merchant": .configurationMerchant
            case "configuration.recipient": .configurationRecipient
            case "defaults": .defaults
            case "future_requirements": .futureRequirements
            case "identity": .identity
            case "requirements": .requirements
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .configurationCustomer: "configuration.customer"
        case .configurationMerchant: "configuration.merchant"
        case .configurationRecipient: "configuration.recipient"
        case .defaults: "defaults"
        case .futureRequirements: "future_requirements"
        case .identity: "identity"
        case .requirements: "requirements"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Reject.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "credit": .credit
            case "fraud_no_intent_to_fulfill": .fraudNoIntentToFulfill
            case "fraud_other": .fraudOther
            case "fraud_payment_method_casher": .fraudPaymentMethodCasher
            case "fraud_payment_method_tester": .fraudPaymentMethodTester
            case "other": .other
            case "terms_of_service": .termsOfService
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credit: "credit"
        case .fraudNoIntentToFulfill: "fraud_no_intent_to_fulfill"
        case .fraudOther: "fraud_other"
        case .fraudPaymentMethodCasher: "fraud_payment_method_casher"
        case .fraudPaymentMethodTester: "fraud_payment_method_tester"
        case .other: "other"
        case .termsOfService: "terms_of_service"
        case .otherValue(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Reject {
    public enum Include: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case configurationCustomer
        case configurationMerchant
        case configurationRecipient
        case defaults
        case futureRequirements
        case identity
        case requirements
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Reject {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case fraudNoIntentToFulfill
        case fraudOther
        case fraudPaymentMethodCasher
        case fraudPaymentMethodTester
        case other
        case termsOfService
        case otherValue(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.UnrejectHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.Core.Accounts.Request.UnrejectHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Unreject.Include {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "configuration.customer": .configurationCustomer
            case "configuration.merchant": .configurationMerchant
            case "configuration.recipient": .configurationRecipient
            case "defaults": .defaults
            case "future_requirements": .futureRequirements
            case "identity": .identity
            case "requirements": .requirements
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .configurationCustomer: "configuration.customer"
        case .configurationMerchant: "configuration.merchant"
        case .configurationRecipient: "configuration.recipient"
        case .defaults: "defaults"
        case .futureRequirements: "future_requirements"
        case .identity: "identity"
        case .requirements: "requirements"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.Request.Unreject {
    public enum Include: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case configurationCustomer
        case configurationMerchant
        case configurationRecipient
        case defaults
        case futureRequirements
        case identity
        case requirements
        case other(String)
    }
}
