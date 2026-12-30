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
public import Stripe_Types_7

extension StripeContracts9.ThreeDSecure {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authentications: Authentications.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts9.ThreeDSecure.Authentications.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts9.ThreeDSecure.Authentications.Reply.List
            func create(
                _ headers: StripeContracts9.ThreeDSecure.Authentications.Request.CreateHeaders,
                _ request: StripeContracts9.ThreeDSecure.Authentications.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.ThreeDSecureAuthentication
            func get(authentication: String, _ query: StripeContracts9.ThreeDSecure.Authentications.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.ThreeDSecureAuthentication
            func cancel(
                authentication: String,
                _ headers: StripeContracts9.ThreeDSecure.Authentications.Request.CancelHeaders,
                _ request: StripeContracts9.ThreeDSecure.Authentications.Request.Cancel
            ) async throws(Stripe.Failure) -> Stripe.ThreeDSecureAuthentication
            func submit(
                authentication: String,
                _ headers: StripeContracts9.ThreeDSecure.Authentications.Request.SubmitHeaders,
                _ request: StripeContracts9.ThreeDSecure.Authentications.Request.Submit
            ) async throws(Stripe.Failure) -> Stripe.ThreeDSecureAuthentication
        }
    }
}

extension StripeContracts9.ThreeDSecure.Authentications: HTTP.Interface {}

extension StripeContracts9.ThreeDSecure.Authentications.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/three_d_secure/authentications"
        HTTP.Query.form(StripeContracts9.ThreeDSecure.Authentications.Request.ListQuery.self)
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/three_d_secure/authentications"
        HTTP.Header.record(StripeContracts9.ThreeDSecure.Authentications.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts9.ThreeDSecure.Authentications.Request.Create.self)
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/three_d_secure/authentications"
        \.authentication
        HTTP.Query.form(StripeContracts9.ThreeDSecure.Authentications.Request.GetQuery.self)
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/three_d_secure/authentications"
        \.authentication
        "cancel"
        HTTP.Header.record(StripeContracts9.ThreeDSecure.Authentications.Request.CancelHeaders.self)
        HTTP.Body.form(StripeContracts9.ThreeDSecure.Authentications.Request.Cancel.self)
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Submit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/three_d_secure/authentications"
        \.authentication
        "submit"
        HTTP.Header.record(StripeContracts9.ThreeDSecure.Authentications.Request.SubmitHeaders.self)
        HTTP.Body.form(StripeContracts9.ThreeDSecure.Authentications.Request.Submit.self)
    }
}

extension StripeContracts9.ThreeDSecure.Authentications {
    public enum Request {}
}

extension StripeContracts9.ThreeDSecure.Authentications.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var created: StripeContracts9.ThreeDSecure.Authentications.Request.ListQuery.Created?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?
        public var status: StripeContracts9.ThreeDSecure.Authentications.Request.ListQuery.Status?

        public init(
            created: StripeContracts9.ThreeDSecure.Authentications.Request.ListQuery.Created? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil,
            status: StripeContracts9.ThreeDSecure.Authentications.Request.ListQuery.Status? = nil
        ) {
            self.created = created
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.status = status
        }
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var channel: StripeContracts9.ThreeDSecure.Authentications.Request.Create.Channel
        public var messageCategory: StripeContracts9.ThreeDSecure.Authentications.Request.Create.MessageCategory
        public var acquirerDetails: StripeContracts9.ThreeDSecure.Authentications.Request.Create.AcquirerDetails?
        public var amount: Int64?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var directoryServer: StripeContracts9.ThreeDSecure.Authentications.Request.Create.DirectoryServer?
        public var expand: [String]?
        public var flowPreference: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FlowPreference?
        public var futureUsage: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FutureUsage?
        public var metadata: Stripe.Change<[String: String]>?
        public var paymentMethod: String?
        public var paymentMethodData: StripeContracts9.ThreeDSecure.Authentications.Request.Create.PaymentMethodData?
        public var reason: StripeContracts9.ThreeDSecure.Authentications.Request.Create.Reason?
        public var shippingAddress: StripeContracts9.ThreeDSecure.Authentications.Request.Create.ShippingAddress?
        public var submit: StripeContracts9.ThreeDSecure.Authentications.Request.Create.Submit?

        @inline(never)
        public init(
            channel: StripeContracts9.ThreeDSecure.Authentications.Request.Create.Channel,
            messageCategory: StripeContracts9.ThreeDSecure.Authentications.Request.Create.MessageCategory,
            acquirerDetails: StripeContracts9.ThreeDSecure.Authentications.Request.Create.AcquirerDetails? = nil,
            amount: Int64? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            directoryServer: StripeContracts9.ThreeDSecure.Authentications.Request.Create.DirectoryServer? = nil,
            expand: [String]? = nil,
            flowPreference: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FlowPreference? = nil,
            futureUsage: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FutureUsage? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            paymentMethod: String? = nil,
            paymentMethodData: StripeContracts9.ThreeDSecure.Authentications.Request.Create.PaymentMethodData? = nil,
            reason: StripeContracts9.ThreeDSecure.Authentications.Request.Create.Reason? = nil,
            shippingAddress: StripeContracts9.ThreeDSecure.Authentications.Request.Create.ShippingAddress? = nil,
            submit: StripeContracts9.ThreeDSecure.Authentications.Request.Create.Submit? = nil
        ) {
            self.channel = channel
            self.messageCategory = messageCategory
            self.acquirerDetails = acquirerDetails
            self.amount = amount
            self.currency = currency
            self.directoryServer = directoryServer
            self.expand = expand
            self.flowPreference = flowPreference
            self.futureUsage = futureUsage
            self.metadata = metadata
            self.paymentMethod = paymentMethod
            self.paymentMethodData = paymentMethodData
            self.reason = reason
            self.shippingAddress = shippingAddress
            self.submit = submit
        }
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request {
    public struct CancelHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request {
    @Form(keys: .snake)
    public struct Cancel: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var metadata: Stripe.Change<[String: String]>?

        public init(expand: [String]? = nil, metadata: Stripe.Change<[String: String]>? = nil) {
            self.expand = expand
            self.metadata = metadata
        }
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request {
    public struct SubmitHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request {
    @Form(keys: .snake)
    public struct Submit: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var fingerprintingResult: String?
        public var metadata: Stripe.Change<[String: String]>?

        public init(expand: [String]? = nil, fingerprintingResult: String? = nil, metadata: Stripe.Change<[String: String]>? = nil) {
            self.expand = expand
            self.fingerprintingResult = fingerprintingResult
            self.metadata = metadata
        }
    }
}

extension StripeContracts9.ThreeDSecure.Authentications {
    public enum Reply {}
}

extension StripeContracts9.ThreeDSecure.Authentications.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.ThreeDSecureAuthentication]
        public var hasMore: Bool
        public let object: StripeContracts9.ThreeDSecure.Authentications.Reply.List.Object
        public var url: String

        public init(data: [Stripe.ThreeDSecureAuthentication], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.ThreeDSecureAuthentication], hasMore: Bool, object: StripeContracts9.ThreeDSecure.Authentications.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts9.ThreeDSecure.Authentications.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts9.ThreeDSecure.Authentications.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.ListQuery.Created {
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

extension StripeContracts9.ThreeDSecure.Authentications.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts9.ThreeDSecure.Authentications.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case canceled
        case error
        case failed
        case requiresChallenge = "requires_challenge"
        case requiresSubmission = "requires_submission"
        case succeeded
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts9.ThreeDSecure.Authentications.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.Channel.ThreeRI.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.Channel.ThreeRI {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case delayedShipment = "delayed_shipment"
        case otherPayment = "other_payment"
        case recurring
        case splitShipment = "split_shipment"
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.Channel.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.Channel {
    @Form(keys: .snake)
    public struct Browser: Hashable, Sendable, Form.Coded {
        public var acceptHeader: String
        public var ipAddress: String
        public var javascriptEnabled: Bool
        public var language: String
        public var userAgent: String
        public var colorDepth: Int64?
        public var deviceId: String?
        public var javaEnabled: Bool?
        public var screenHeight: Int64?
        public var screenWidth: Int64?
        public var timezoneOffset: Int64?

        public init(
            acceptHeader: String,
            ipAddress: String,
            javascriptEnabled: Bool,
            language: String,
            userAgent: String,
            colorDepth: Int64? = nil,
            deviceId: String? = nil,
            javaEnabled: Bool? = nil,
            screenHeight: Int64? = nil,
            screenWidth: Int64? = nil,
            timezoneOffset: Int64? = nil
        ) {
            self.acceptHeader = acceptHeader
            self.ipAddress = ipAddress
            self.javascriptEnabled = javascriptEnabled
            self.language = language
            self.userAgent = userAgent
            self.colorDepth = colorDepth
            self.deviceId = deviceId
            self.javaEnabled = javaEnabled
            self.screenHeight = screenHeight
            self.screenWidth = screenWidth
            self.timezoneOffset = timezoneOffset
        }
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.Channel {
    @Form(keys: .snake)
    public struct ThreeRI: Hashable, Sendable, Form.Coded {
        public var previousAuthentication: String
        public var type: StripeContracts9.ThreeDSecure.Authentications.Request.Create.Channel.ThreeRI.TypeValue

        public init(previousAuthentication: String, type: StripeContracts9.ThreeDSecure.Authentications.Request.Create.Channel.ThreeRI.TypeValue) {
            self.previousAuthentication = previousAuthentication
            self.type = type
        }
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.Channel {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case browser
        case threeRI = "three_r_i"
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.DirectoryServer {
    public var description: String { rawValue }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.FlowPreference.Challenge.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.FlowPreference.Challenge {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case mandated
        case preferred
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.FlowPreference.DataShare.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.FlowPreference.DataShare {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case dsSpecific = "ds_specific"
        case emvStandard = "emv_standard"
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.FlowPreference.Frictionless.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.FlowPreference.Frictionless {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case lowRisk = "low_risk"
        case none
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.FlowPreference.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.FlowPreference {
    @Form(keys: .snake)
    public struct Challenge: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FlowPreference.Challenge.TypeValue

        public init(type: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FlowPreference.Challenge.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.FlowPreference {
    @Form(keys: .snake)
    public struct DataShare: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FlowPreference.DataShare.TypeValue

        public init(type: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FlowPreference.DataShare.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.FlowPreference {
    @Form(keys: .snake)
    public struct Frictionless: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FlowPreference.Frictionless.TypeValue

        public init(type: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FlowPreference.Frictionless.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.FlowPreference {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case challenge
        case dataShare = "data_share"
        case frictionless
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.FutureUsage.Installment.Expiry.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.FutureUsage.Installment.Expiry {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case date
        case never
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.FutureUsage.Installment {
    @Form(keys: .snake)
    public struct Expiry: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FutureUsage.Installment.Expiry.TypeValue
        public var date: String?

        public init(type: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FutureUsage.Installment.Expiry.TypeValue, date: String? = nil) {
            self.type = type
            self.date = date
        }
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.FutureUsage.Recurring.Expiry.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.FutureUsage.Recurring.Expiry {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case date
        case never
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.FutureUsage.Recurring {
    @Form(keys: .snake)
    public struct Expiry: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FutureUsage.Recurring.Expiry.TypeValue
        public var date: String?

        public init(type: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FutureUsage.Recurring.Expiry.TypeValue, date: String? = nil) {
            self.type = type
            self.date = date
        }
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.FutureUsage.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.FutureUsage {
    @Form(keys: .snake)
    public struct Installment: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var expiry: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FutureUsage.Installment.Expiry
        public var number: Int64
        public var interval: String?
        public var intervalCount: Int64?

        public init(
            amount: Int64,
            expiry: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FutureUsage.Installment.Expiry,
            number: Int64,
            interval: String? = nil,
            intervalCount: Int64? = nil
        ) {
            self.amount = amount
            self.expiry = expiry
            self.number = number
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.FutureUsage {
    @Form(keys: .snake)
    public struct Recurring: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var expiry: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FutureUsage.Recurring.Expiry
        public var interval: String?
        public var intervalCount: Int64?

        public init(amount: Int64, expiry: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FutureUsage.Recurring.Expiry, interval: String? = nil, intervalCount: Int64? = nil) {
            self.amount = amount
            self.expiry = expiry
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.FutureUsage {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cardOnFile = "card_on_file"
        case installment
        case recurring
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.MessageCategory {
    public var description: String { rawValue }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.PaymentMethodData.BillingDetails {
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

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.PaymentMethodData.Card {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts9.ThreeDSecure.Authentications.Request.Create.PaymentMethodData.Card.CardValue.fields, node) { return .card(value) }
                if let value = Stripe.read(StripeContracts9.ThreeDSecure.Authentications.Request.Create.PaymentMethodData.Card.CardToken.fields, node) { return .cardToken(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .card(let value): try StripeContracts9.ThreeDSecure.Authentications.Request.Create.PaymentMethodData.Card.CardValue.fields.serialize(value, into: &node)
                case .cardToken(let value): try StripeContracts9.ThreeDSecure.Authentications.Request.Create.PaymentMethodData.Card.CardToken.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.PaymentMethodData.Card {
    @Form(keys: .snake)
    public struct CardValue: Hashable, Sendable, Form.Coded {
        public var expMonth: Int64
        public var expYear: Int64
        public var number: String
        public var cvc: String?

        public init(expMonth: Int64, expYear: Int64, number: String, cvc: String? = nil) {
            self.expMonth = expMonth
            self.expYear = expYear
            self.number = number
            self.cvc = cvc
        }
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.PaymentMethodData.Card {
    @Form(keys: .snake)
    public struct CardToken: Hashable, Sendable, Form.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.PaymentMethodData.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct BillingDetails: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts9.ThreeDSecure.Authentications.Request.Create.PaymentMethodData.BillingDetails.Address?
        public var email: String?
        public var name: String?
        public var phone: String?

        public init(
            address: StripeContracts9.ThreeDSecure.Authentications.Request.Create.PaymentMethodData.BillingDetails.Address? = nil,
            email: String? = nil,
            name: String? = nil,
            phone: String? = nil
        ) {
            self.address = address
            self.email = email
            self.name = name
            self.phone = phone
        }
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.PaymentMethodData {
    public indirect enum Card: Hashable, Sendable, Form.Coded {
        case card(StripeContracts9.ThreeDSecure.Authentications.Request.Create.PaymentMethodData.Card.CardValue)
        case cardToken(StripeContracts9.ThreeDSecure.Authentications.Request.Create.PaymentMethodData.Card.CardToken)
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.PaymentMethodData {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case card
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.Reason {
    public var description: String { rawValue }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create.Submit {
    public var description: String { rawValue }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create {
    @Form(keys: .snake)
    public struct AcquirerDetails: Hashable, Sendable, Form.Coded {
        public var acquirerBin: String
        public var acquirerCountry: String
        public var acquirerMerchantId: String
        public var mcc: String?
        public var merchantName: String?
        public var requestorId: String?

        public init(acquirerBin: String, acquirerCountry: String, acquirerMerchantId: String, mcc: String? = nil, merchantName: String? = nil, requestorId: String? = nil) {
            self.acquirerBin = acquirerBin
            self.acquirerCountry = acquirerCountry
            self.acquirerMerchantId = acquirerMerchantId
            self.mcc = mcc
            self.merchantName = merchantName
            self.requestorId = requestorId
        }
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create {
    @Form(keys: .snake)
    public struct Channel: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts9.ThreeDSecure.Authentications.Request.Create.Channel.TypeValue
        public var browser: StripeContracts9.ThreeDSecure.Authentications.Request.Create.Channel.Browser?
        public var threeRI: StripeContracts9.ThreeDSecure.Authentications.Request.Create.Channel.ThreeRI?

        public init(
            type: StripeContracts9.ThreeDSecure.Authentications.Request.Create.Channel.TypeValue,
            browser: StripeContracts9.ThreeDSecure.Authentications.Request.Create.Channel.Browser? = nil,
            threeRI: StripeContracts9.ThreeDSecure.Authentications.Request.Create.Channel.ThreeRI? = nil
        ) {
            self.type = type
            self.browser = browser
            self.threeRI = threeRI
        }
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create {
    public enum DirectoryServer: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case americanExpress = "american_express"
        case cartesBancaires = "cartes_bancaires"
        case discover
        case mastercard
        case visa
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create {
    @Form(keys: .snake)
    public struct FlowPreference: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FlowPreference.TypeValue
        public var challenge: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FlowPreference.Challenge?
        public var dataShare: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FlowPreference.DataShare?
        public var frictionless: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FlowPreference.Frictionless?

        public init(
            type: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FlowPreference.TypeValue,
            challenge: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FlowPreference.Challenge? = nil,
            dataShare: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FlowPreference.DataShare? = nil,
            frictionless: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FlowPreference.Frictionless? = nil
        ) {
            self.type = type
            self.challenge = challenge
            self.dataShare = dataShare
            self.frictionless = frictionless
        }
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create {
    @Form(keys: .snake)
    public struct FutureUsage: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FutureUsage.TypeValue
        public var installment: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FutureUsage.Installment?
        public var recurring: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FutureUsage.Recurring?

        public init(
            type: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FutureUsage.TypeValue,
            installment: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FutureUsage.Installment? = nil,
            recurring: StripeContracts9.ThreeDSecure.Authentications.Request.Create.FutureUsage.Recurring? = nil
        ) {
            self.type = type
            self.installment = installment
            self.recurring = recurring
        }
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create {
    public enum MessageCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case nonPaymentAuthentication = "non_payment_authentication"
        case paymentAuthentication = "payment_authentication"
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create {
    @Form(keys: .snake)
    public struct PaymentMethodData: Hashable, Sendable, Form.Coded {
        public var card: StripeContracts9.ThreeDSecure.Authentications.Request.Create.PaymentMethodData.Card
        public let type: StripeContracts9.ThreeDSecure.Authentications.Request.Create.PaymentMethodData.TypeValue
        public var billingDetails: StripeContracts9.ThreeDSecure.Authentications.Request.Create.PaymentMethodData.BillingDetails?

        public init(
            card: StripeContracts9.ThreeDSecure.Authentications.Request.Create.PaymentMethodData.Card,
            billingDetails: StripeContracts9.ThreeDSecure.Authentications.Request.Create.PaymentMethodData.BillingDetails? = nil
        ) {
            self.card = card
            self.billingDetails = billingDetails
            self.type = .card
        }

        private init(
            card: StripeContracts9.ThreeDSecure.Authentications.Request.Create.PaymentMethodData.Card,
            type: StripeContracts9.ThreeDSecure.Authentications.Request.Create.PaymentMethodData.TypeValue,
            billingDetails: StripeContracts9.ThreeDSecure.Authentications.Request.Create.PaymentMethodData.BillingDetails?
        ) {
            self.card = card
            self.type = type
            self.billingDetails = billingDetails
        }
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create {
    public enum Reason: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cardholderAuthentication = "cardholder_authentication"
        case issuerRequested = "issuer_requested"
        case liabilityShift = "liability_shift"
        case processingCosts = "processing_costs"
        case regulatoryCompliance = "regulatory_compliance"
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create {
    @Form(keys: .snake)
    public struct ShippingAddress: Hashable, Sendable, Form.Coded {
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

extension StripeContracts9.ThreeDSecure.Authentications.Request.Create {
    public enum Submit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case ifFingerprintingNotSupported = "if_fingerprinting_not_supported"
        case never
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.CancelHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.CancelHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.SubmitHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.ThreeDSecure.Authentications.Request.SubmitHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
