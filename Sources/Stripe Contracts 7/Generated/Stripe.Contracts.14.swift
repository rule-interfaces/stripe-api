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
import JSON
import JSON_ISO_4217
public import Stripe_Types
public import Stripe_Types_6

extension StripeContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sources: Sources.Interface, Sendable {
        public protocol Interface {
            var mandateNotifications: StripeContracts7.Sources.MandateNotifications { get }
            var sourceTransactions: StripeContracts7.Sources.SourceTransactions { get }
            func create(_ headers: StripeContracts7.Sources.Request.CreateHeaders, _ request: StripeContracts7.Sources.Request.Create) async throws(Stripe.Failure) -> Stripe.Source
            func get(source: String, _ query: StripeContracts7.Sources.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.Source
            func update(source: String, _ headers: StripeContracts7.Sources.Request.UpdateHeaders, _ request: StripeContracts7.Sources.Request.Update) async throws(Stripe.Failure) -> Stripe.Source
            func verify(source: String, _ headers: StripeContracts7.Sources.Request.VerifyHeaders, _ request: StripeContracts7.Sources.Request.Verify) async throws(Stripe.Failure) -> Stripe.Source
        }
    }
}

extension StripeContracts7.Sources: HTTP.Interface {}

extension StripeContracts7.Sources.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/sources"
        HTTP.Header.record(StripeContracts7.Sources.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts7.Sources.Request.Create.self)
    }
}

extension StripeContracts7.Sources.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/sources"
        \.source
        HTTP.Query.form(StripeContracts7.Sources.Request.GetQuery.self)
    }
}

extension StripeContracts7.Sources.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/sources"
        \.source
        HTTP.Header.record(StripeContracts7.Sources.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts7.Sources.Request.Update.self)
    }
}

extension StripeContracts7.Sources.Verify: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/sources"
        \.source
        "verify"
        HTTP.Header.record(StripeContracts7.Sources.Request.VerifyHeaders.self)
        HTTP.Body.form(StripeContracts7.Sources.Request.Verify.self)
    }
}

extension StripeContracts7.Sources {
    public enum Request {}
}

extension StripeContracts7.Sources.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.Sources.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var customer: String?
        public var expand: [String]?
        public var flow: StripeContracts7.Sources.Request.Create.Flow?
        public var mandate: StripeContracts7.Sources.Request.Create.Mandate?
        public var metadata: [String: String]?
        public var originalSource: String?
        public var owner: StripeContracts7.Sources.Request.Create.Owner?
        public var receiver: StripeContracts7.Sources.Request.Create.Receiver?
        public var redirect: StripeContracts7.Sources.Request.Create.Redirect?
        public var sourceOrder: StripeContracts7.Sources.Request.Create.SourceOrder?
        public var statementDescriptor: String?
        public var token: String?
        public var type: String?
        public var usage: StripeContracts7.Sources.Request.Create.Usage?

        @inline(never)
        public init(
            amount: Int64? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            customer: String? = nil,
            expand: [String]? = nil,
            flow: StripeContracts7.Sources.Request.Create.Flow? = nil,
            mandate: StripeContracts7.Sources.Request.Create.Mandate? = nil,
            metadata: [String: String]? = nil,
            originalSource: String? = nil,
            owner: StripeContracts7.Sources.Request.Create.Owner? = nil,
            receiver: StripeContracts7.Sources.Request.Create.Receiver? = nil,
            redirect: StripeContracts7.Sources.Request.Create.Redirect? = nil,
            sourceOrder: StripeContracts7.Sources.Request.Create.SourceOrder? = nil,
            statementDescriptor: String? = nil,
            token: String? = nil,
            type: String? = nil,
            usage: StripeContracts7.Sources.Request.Create.Usage? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.customer = customer
            self.expand = expand
            self.flow = flow
            self.mandate = mandate
            self.metadata = metadata
            self.originalSource = originalSource
            self.owner = owner
            self.receiver = receiver
            self.redirect = redirect
            self.sourceOrder = sourceOrder
            self.statementDescriptor = statementDescriptor
            self.token = token
            self.type = type
            self.usage = usage
        }
    }
}

extension StripeContracts7.Sources.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var clientSecret: String?
        public var expand: [String]?

        public init(clientSecret: String? = nil, expand: [String]? = nil) {
            self.clientSecret = clientSecret
            self.expand = expand
        }
    }
}

extension StripeContracts7.Sources.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.Sources.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var expand: [String]?
        public var mandate: StripeContracts7.Sources.Request.Update.Mandate?
        public var metadata: Stripe.Change<[String: String]>?
        public var owner: StripeContracts7.Sources.Request.Update.Owner?
        public var sourceOrder: StripeContracts7.Sources.Request.Update.SourceOrder?

        @inline(never)
        public init(
            amount: Int64? = nil,
            expand: [String]? = nil,
            mandate: StripeContracts7.Sources.Request.Update.Mandate? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            owner: StripeContracts7.Sources.Request.Update.Owner? = nil,
            sourceOrder: StripeContracts7.Sources.Request.Update.SourceOrder? = nil
        ) {
            self.amount = amount
            self.expand = expand
            self.mandate = mandate
            self.metadata = metadata
            self.owner = owner
            self.sourceOrder = sourceOrder
        }
    }
}

extension StripeContracts7.Sources.Request {
    public struct VerifyHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.Sources.Request {
    @Form(keys: .snake)
    public struct Verify: Hashable, Sendable, Form.Coded {
        public var values: [String]
        public var expand: [String]?

        public init(values: [String], expand: [String]? = nil) {
            self.values = values
            self.expand = expand
        }
    }
}

extension StripeContracts7.Sources.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts7.Sources.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.Sources.Request.Create.Flow {
    public var description: String { rawValue }
}

extension StripeContracts7.Sources.Request.Create.Mandate.Acceptance.Status {
    public var description: String { rawValue }
}

extension StripeContracts7.Sources.Request.Create.Mandate.Acceptance.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.Sources.Request.Create.Mandate.Acceptance {
    @Form(keys: .snake)
    public struct Offline: Hashable, Sendable, Form.Coded {
        public var contactEmail: String

        public init(contactEmail: String) {
            self.contactEmail = contactEmail
        }
    }
}

extension StripeContracts7.Sources.Request.Create.Mandate.Acceptance {
    @Form(keys: .snake)
    public struct Online: Hashable, Sendable, Form.Coded {
        public var date: Int64?
        public var ip: String?
        public var userAgent: String?

        public init(date: Int64? = nil, ip: String? = nil, userAgent: String? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts7.Sources.Request.Create.Mandate.Acceptance {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accepted
        case pending
        case refused
        case revoked
    }
}

extension StripeContracts7.Sources.Request.Create.Mandate.Acceptance {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case offline
        case online
    }
}

extension StripeContracts7.Sources.Request.Create.Mandate.Interval {
    public var description: String { rawValue }
}

extension StripeContracts7.Sources.Request.Create.Mandate.NotificationMethod {
    public var description: String { rawValue }
}

extension StripeContracts7.Sources.Request.Create.Mandate {
    @Form(keys: .snake)
    public struct Acceptance: Hashable, Sendable, Form.Coded {
        public var status: StripeContracts7.Sources.Request.Create.Mandate.Acceptance.Status
        public var date: Int64?
        public var ip: String?
        public var offline: StripeContracts7.Sources.Request.Create.Mandate.Acceptance.Offline?
        public var online: StripeContracts7.Sources.Request.Create.Mandate.Acceptance.Online?
        public var type: StripeContracts7.Sources.Request.Create.Mandate.Acceptance.TypeValue?
        public var userAgent: String?

        public init(
            status: StripeContracts7.Sources.Request.Create.Mandate.Acceptance.Status,
            date: Int64? = nil,
            ip: String? = nil,
            offline: StripeContracts7.Sources.Request.Create.Mandate.Acceptance.Offline? = nil,
            online: StripeContracts7.Sources.Request.Create.Mandate.Acceptance.Online? = nil,
            type: StripeContracts7.Sources.Request.Create.Mandate.Acceptance.TypeValue? = nil,
            userAgent: String? = nil
        ) {
            self.status = status
            self.date = date
            self.ip = ip
            self.offline = offline
            self.online = online
            self.type = type
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts7.Sources.Request.Create.Mandate {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneTime = "one_time"
        case scheduled
        case variable
    }
}

extension StripeContracts7.Sources.Request.Create.Mandate {
    public enum NotificationMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case deprecatedNone = "deprecated_none"
        case email
        case manual
        case none
        case stripeEmail = "stripe_email"
    }
}

extension StripeContracts7.Sources.Request.Create.Owner {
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

extension StripeContracts7.Sources.Request.Create.Receiver.RefundAttributesMethod {
    public var description: String { rawValue }
}

extension StripeContracts7.Sources.Request.Create.Receiver {
    public enum RefundAttributesMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case email
        case manual
        case none
    }
}

extension StripeContracts7.Sources.Request.Create.SourceOrder.Items.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.Sources.Request.Create.SourceOrder.Items {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case discount
        case shipping
        case sku
        case tax
    }
}

extension StripeContracts7.Sources.Request.Create.SourceOrder.Shipping {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var line1: String
        public var city: String?
        public var country: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(line1: String, city: String? = nil, country: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.line1 = line1
            self.city = city
            self.country = country
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts7.Sources.Request.Create.SourceOrder {
    @Form(keys: .snake)
    public struct Items: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var description: String?
        public var parent: String?
        public var quantity: Int64?
        public var type: StripeContracts7.Sources.Request.Create.SourceOrder.Items.TypeValue?

        public init(
            amount: Int64? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            description: String? = nil,
            parent: String? = nil,
            quantity: Int64? = nil,
            type: StripeContracts7.Sources.Request.Create.SourceOrder.Items.TypeValue? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.description = description
            self.parent = parent
            self.quantity = quantity
            self.type = type
        }
    }
}

extension StripeContracts7.Sources.Request.Create.SourceOrder {
    @Form(keys: .snake)
    public struct Shipping: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts7.Sources.Request.Create.SourceOrder.Shipping.Address
        public var carrier: String?
        public var name: String?
        public var phone: String?
        public var trackingNumber: String?

        public init(address: StripeContracts7.Sources.Request.Create.SourceOrder.Shipping.Address, carrier: String? = nil, name: String? = nil, phone: String? = nil, trackingNumber: String? = nil) {
            self.address = address
            self.carrier = carrier
            self.name = name
            self.phone = phone
            self.trackingNumber = trackingNumber
        }
    }
}

extension StripeContracts7.Sources.Request.Create.Usage {
    public var description: String { rawValue }
}

extension StripeContracts7.Sources.Request.Create {
    public enum Flow: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case codeVerification = "code_verification"
        case none
        case receiver
        case redirect
    }
}

extension StripeContracts7.Sources.Request.Create {
    @Form(keys: .snake)
    public struct Mandate: Hashable, Sendable, Form.Coded {
        public var acceptance: StripeContracts7.Sources.Request.Create.Mandate.Acceptance?
        public var amount: Stripe.Change<Int64>?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var interval: StripeContracts7.Sources.Request.Create.Mandate.Interval?
        public var notificationMethod: StripeContracts7.Sources.Request.Create.Mandate.NotificationMethod?

        public init(
            acceptance: StripeContracts7.Sources.Request.Create.Mandate.Acceptance? = nil,
            amount: Stripe.Change<Int64>? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            interval: StripeContracts7.Sources.Request.Create.Mandate.Interval? = nil,
            notificationMethod: StripeContracts7.Sources.Request.Create.Mandate.NotificationMethod? = nil
        ) {
            self.acceptance = acceptance
            self.amount = amount
            self.currency = currency
            self.interval = interval
            self.notificationMethod = notificationMethod
        }
    }
}

extension StripeContracts7.Sources.Request.Create {
    @Form(keys: .snake)
    public struct Owner: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts7.Sources.Request.Create.Owner.Address?
        public var email: String?
        public var name: String?
        public var phone: String?

        public init(address: StripeContracts7.Sources.Request.Create.Owner.Address? = nil, email: String? = nil, name: String? = nil, phone: String? = nil) {
            self.address = address
            self.email = email
            self.name = name
            self.phone = phone
        }
    }
}

extension StripeContracts7.Sources.Request.Create {
    @Form(keys: .snake)
    public struct Receiver: Hashable, Sendable, Form.Coded {
        public var refundAttributesMethod: StripeContracts7.Sources.Request.Create.Receiver.RefundAttributesMethod?

        public init(refundAttributesMethod: StripeContracts7.Sources.Request.Create.Receiver.RefundAttributesMethod? = nil) {
            self.refundAttributesMethod = refundAttributesMethod
        }
    }
}

extension StripeContracts7.Sources.Request.Create {
    @Form(keys: .snake)
    public struct Redirect: Hashable, Sendable, Form.Coded {
        public var returnUrl: String

        public init(returnUrl: String) {
            self.returnUrl = returnUrl
        }
    }
}

extension StripeContracts7.Sources.Request.Create {
    @Form(keys: .snake)
    public struct SourceOrder: Hashable, Sendable, Form.Coded {
        public var items: [StripeContracts7.Sources.Request.Create.SourceOrder.Items]?
        public var shipping: StripeContracts7.Sources.Request.Create.SourceOrder.Shipping?

        public init(items: [StripeContracts7.Sources.Request.Create.SourceOrder.Items]? = nil, shipping: StripeContracts7.Sources.Request.Create.SourceOrder.Shipping? = nil) {
            self.items = items
            self.shipping = shipping
        }
    }
}

extension StripeContracts7.Sources.Request.Create {
    public enum Usage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case reusable
        case singleUse = "single_use"
    }
}

extension StripeContracts7.Sources.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts7.Sources.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.Sources.Request.Update.Mandate.Acceptance.Status {
    public var description: String { rawValue }
}

extension StripeContracts7.Sources.Request.Update.Mandate.Acceptance.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.Sources.Request.Update.Mandate.Acceptance {
    @Form(keys: .snake)
    public struct Offline: Hashable, Sendable, Form.Coded {
        public var contactEmail: String

        public init(contactEmail: String) {
            self.contactEmail = contactEmail
        }
    }
}

extension StripeContracts7.Sources.Request.Update.Mandate.Acceptance {
    @Form(keys: .snake)
    public struct Online: Hashable, Sendable, Form.Coded {
        public var date: Int64?
        public var ip: String?
        public var userAgent: String?

        public init(date: Int64? = nil, ip: String? = nil, userAgent: String? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts7.Sources.Request.Update.Mandate.Acceptance {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accepted
        case pending
        case refused
        case revoked
    }
}

extension StripeContracts7.Sources.Request.Update.Mandate.Acceptance {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case offline
        case online
    }
}

extension StripeContracts7.Sources.Request.Update.Mandate.Interval {
    public var description: String { rawValue }
}

extension StripeContracts7.Sources.Request.Update.Mandate.NotificationMethod {
    public var description: String { rawValue }
}

extension StripeContracts7.Sources.Request.Update.Mandate {
    @Form(keys: .snake)
    public struct Acceptance: Hashable, Sendable, Form.Coded {
        public var status: StripeContracts7.Sources.Request.Update.Mandate.Acceptance.Status
        public var date: Int64?
        public var ip: String?
        public var offline: StripeContracts7.Sources.Request.Update.Mandate.Acceptance.Offline?
        public var online: StripeContracts7.Sources.Request.Update.Mandate.Acceptance.Online?
        public var type: StripeContracts7.Sources.Request.Update.Mandate.Acceptance.TypeValue?
        public var userAgent: String?

        public init(
            status: StripeContracts7.Sources.Request.Update.Mandate.Acceptance.Status,
            date: Int64? = nil,
            ip: String? = nil,
            offline: StripeContracts7.Sources.Request.Update.Mandate.Acceptance.Offline? = nil,
            online: StripeContracts7.Sources.Request.Update.Mandate.Acceptance.Online? = nil,
            type: StripeContracts7.Sources.Request.Update.Mandate.Acceptance.TypeValue? = nil,
            userAgent: String? = nil
        ) {
            self.status = status
            self.date = date
            self.ip = ip
            self.offline = offline
            self.online = online
            self.type = type
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts7.Sources.Request.Update.Mandate {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneTime = "one_time"
        case scheduled
        case variable
    }
}

extension StripeContracts7.Sources.Request.Update.Mandate {
    public enum NotificationMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case deprecatedNone = "deprecated_none"
        case email
        case manual
        case none
        case stripeEmail = "stripe_email"
    }
}

extension StripeContracts7.Sources.Request.Update.Owner {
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

extension StripeContracts7.Sources.Request.Update.SourceOrder.Items.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.Sources.Request.Update.SourceOrder.Items {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case discount
        case shipping
        case sku
        case tax
    }
}

extension StripeContracts7.Sources.Request.Update.SourceOrder.Shipping {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var line1: String
        public var city: String?
        public var country: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(line1: String, city: String? = nil, country: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.line1 = line1
            self.city = city
            self.country = country
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts7.Sources.Request.Update.SourceOrder {
    @Form(keys: .snake)
    public struct Items: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var description: String?
        public var parent: String?
        public var quantity: Int64?
        public var type: StripeContracts7.Sources.Request.Update.SourceOrder.Items.TypeValue?

        public init(
            amount: Int64? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            description: String? = nil,
            parent: String? = nil,
            quantity: Int64? = nil,
            type: StripeContracts7.Sources.Request.Update.SourceOrder.Items.TypeValue? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.description = description
            self.parent = parent
            self.quantity = quantity
            self.type = type
        }
    }
}

extension StripeContracts7.Sources.Request.Update.SourceOrder {
    @Form(keys: .snake)
    public struct Shipping: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts7.Sources.Request.Update.SourceOrder.Shipping.Address
        public var carrier: String?
        public var name: String?
        public var phone: String?
        public var trackingNumber: String?

        public init(address: StripeContracts7.Sources.Request.Update.SourceOrder.Shipping.Address, carrier: String? = nil, name: String? = nil, phone: String? = nil, trackingNumber: String? = nil) {
            self.address = address
            self.carrier = carrier
            self.name = name
            self.phone = phone
            self.trackingNumber = trackingNumber
        }
    }
}

extension StripeContracts7.Sources.Request.Update {
    @Form(keys: .snake)
    public struct Mandate: Hashable, Sendable, Form.Coded {
        public var acceptance: StripeContracts7.Sources.Request.Update.Mandate.Acceptance?
        public var amount: Stripe.Change<Int64>?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var interval: StripeContracts7.Sources.Request.Update.Mandate.Interval?
        public var notificationMethod: StripeContracts7.Sources.Request.Update.Mandate.NotificationMethod?

        public init(
            acceptance: StripeContracts7.Sources.Request.Update.Mandate.Acceptance? = nil,
            amount: Stripe.Change<Int64>? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            interval: StripeContracts7.Sources.Request.Update.Mandate.Interval? = nil,
            notificationMethod: StripeContracts7.Sources.Request.Update.Mandate.NotificationMethod? = nil
        ) {
            self.acceptance = acceptance
            self.amount = amount
            self.currency = currency
            self.interval = interval
            self.notificationMethod = notificationMethod
        }
    }
}

extension StripeContracts7.Sources.Request.Update {
    @Form(keys: .snake)
    public struct Owner: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts7.Sources.Request.Update.Owner.Address?
        public var email: String?
        public var name: String?
        public var phone: String?

        public init(address: StripeContracts7.Sources.Request.Update.Owner.Address? = nil, email: String? = nil, name: String? = nil, phone: String? = nil) {
            self.address = address
            self.email = email
            self.name = name
            self.phone = phone
        }
    }
}

extension StripeContracts7.Sources.Request.Update {
    @Form(keys: .snake)
    public struct SourceOrder: Hashable, Sendable, Form.Coded {
        public var items: [StripeContracts7.Sources.Request.Update.SourceOrder.Items]?
        public var shipping: StripeContracts7.Sources.Request.Update.SourceOrder.Shipping?

        public init(items: [StripeContracts7.Sources.Request.Update.SourceOrder.Items]? = nil, shipping: StripeContracts7.Sources.Request.Update.SourceOrder.Shipping? = nil) {
            self.items = items
            self.shipping = shipping
        }
    }
}

extension StripeContracts7.Sources.Request.VerifyHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts7.Sources.Request.VerifyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
