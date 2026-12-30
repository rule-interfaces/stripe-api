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

extension StripeContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentRecords: PaymentRecords.Interface, Sendable {
        public protocol Interface {
            var reportPayment: StripeContracts6.PaymentRecords.ReportPayment { get }
            func list(_ query: StripeContracts6.PaymentRecords.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts6.PaymentRecords.Reply.List
            func get(id: String, _ query: StripeContracts6.PaymentRecords.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.PaymentRecord
            func reportPaymentAttempt(
                id: String,
                _ headers: StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptHeaders,
                _ request: StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt
            ) async throws(Stripe.Failure) -> Stripe.PaymentRecord
            func reportPaymentAttemptCanceled(
                id: String,
                _ headers: StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptCanceledHeaders,
                _ request: StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptCanceled
            ) async throws(Stripe.Failure) -> Stripe.PaymentRecord
            func reportPaymentAttemptFailed(
                id: String,
                _ headers: StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptFailedHeaders,
                _ request: StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptFailed
            ) async throws(Stripe.Failure) -> Stripe.PaymentRecord
            func reportPaymentAttemptGuaranteed(
                id: String,
                _ headers: StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptGuaranteedHeaders,
                _ request: StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptGuaranteed
            ) async throws(Stripe.Failure) -> Stripe.PaymentRecord
            func reportPaymentAttemptInformational(
                id: String,
                _ headers: StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptInformationalHeaders,
                _ request: StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptInformational
            ) async throws(Stripe.Failure) -> Stripe.PaymentRecord
            func reportRefund(
                id: String,
                _ headers: StripeContracts6.PaymentRecords.Request.ReportRefundHeaders,
                _ request: StripeContracts6.PaymentRecords.Request.ReportRefund
            ) async throws(Stripe.Failure) -> Stripe.PaymentRecord
        }
    }
}

extension StripeContracts6.PaymentRecords: HTTP.Interface {}

extension StripeContracts6.PaymentRecords.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/payment_records"
        HTTP.Query.form(StripeContracts6.PaymentRecords.Request.ListQuery.self)
    }
}

extension StripeContracts6.PaymentRecords.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/payment_records"
        \.id
        HTTP.Query.form(StripeContracts6.PaymentRecords.Request.GetQuery.self)
    }
}

extension StripeContracts6.PaymentRecords.ReportPaymentAttempt: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payment_records"
        \.id
        "report_payment_attempt"
        HTTP.Header.record(StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptHeaders.self)
        HTTP.Body.form(StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.self)
    }
}

extension StripeContracts6.PaymentRecords.ReportPaymentAttemptCanceled: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payment_records"
        \.id
        "report_payment_attempt_canceled"
        HTTP.Header.record(StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptCanceledHeaders.self)
        HTTP.Body.form(StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptCanceled.self)
    }
}

extension StripeContracts6.PaymentRecords.ReportPaymentAttemptFailed: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payment_records"
        \.id
        "report_payment_attempt_failed"
        HTTP.Header.record(StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptFailedHeaders.self)
        HTTP.Body.form(StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptFailed.self)
    }
}

extension StripeContracts6.PaymentRecords.ReportPaymentAttemptGuaranteed: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payment_records"
        \.id
        "report_payment_attempt_guaranteed"
        HTTP.Header.record(StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptGuaranteedHeaders.self)
        HTTP.Body.form(StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptGuaranteed.self)
    }
}

extension StripeContracts6.PaymentRecords.ReportPaymentAttemptInformational: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payment_records"
        \.id
        "report_payment_attempt_informational"
        HTTP.Header.record(StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptInformationalHeaders.self)
        HTTP.Body.form(StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptInformational.self)
    }
}

extension StripeContracts6.PaymentRecords.ReportRefund: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payment_records"
        \.id
        "report_refund"
        HTTP.Header.record(StripeContracts6.PaymentRecords.Request.ReportRefundHeaders.self)
        HTTP.Body.form(StripeContracts6.PaymentRecords.Request.ReportRefund.self)
    }
}

extension StripeContracts6.PaymentRecords {
    public enum Request {}
}

extension StripeContracts6.PaymentRecords.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var createdAfter: Int64?
        public var createdBefore: Int64?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?

        public init(createdAfter: Int64? = nil, createdBefore: Int64? = nil, endingBefore: String? = nil, expand: [String]? = nil, limit: Int64? = nil, startingAfter: String? = nil) {
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts6.PaymentRecords.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts6.PaymentRecords.Request {
    public struct ReportPaymentAttemptHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentRecords.Request {
    @Form(keys: .snake)
    public struct ReportPaymentAttempt: Hashable, Sendable, Form.Coded {
        public var initiatedAt: Int64
        public var canceled: StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.Canceled?
        public var description: String?
        public var expand: [String]?
        public var failed: StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.Failed?
        public var guaranteed: StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.Guaranteed?
        public var metadata: Stripe.Change<[String: String]>?
        public var outcome: StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.Outcome?
        public var paymentMethodDetails: StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.PaymentMethodDetails?
        public var shippingDetails: StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.ShippingDetails?

        public init(
            initiatedAt: Int64,
            canceled: StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.Canceled? = nil,
            description: String? = nil,
            expand: [String]? = nil,
            failed: StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.Failed? = nil,
            guaranteed: StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.Guaranteed? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            outcome: StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.Outcome? = nil,
            paymentMethodDetails: StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.PaymentMethodDetails? = nil,
            shippingDetails: StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.ShippingDetails? = nil
        ) {
            self.initiatedAt = initiatedAt
            self.canceled = canceled
            self.description = description
            self.expand = expand
            self.failed = failed
            self.guaranteed = guaranteed
            self.metadata = metadata
            self.outcome = outcome
            self.paymentMethodDetails = paymentMethodDetails
            self.shippingDetails = shippingDetails
        }
    }
}

extension StripeContracts6.PaymentRecords.Request {
    public struct ReportPaymentAttemptCanceledHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentRecords.Request {
    @Form(keys: .snake)
    public struct ReportPaymentAttemptCanceled: Hashable, Sendable, Form.Coded {
        public var canceledAt: Int64
        public var expand: [String]?
        public var metadata: Stripe.Change<[String: String]>?

        public init(canceledAt: Int64, expand: [String]? = nil, metadata: Stripe.Change<[String: String]>? = nil) {
            self.canceledAt = canceledAt
            self.expand = expand
            self.metadata = metadata
        }
    }
}

extension StripeContracts6.PaymentRecords.Request {
    public struct ReportPaymentAttemptFailedHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentRecords.Request {
    @Form(keys: .snake)
    public struct ReportPaymentAttemptFailed: Hashable, Sendable, Form.Coded {
        public var failedAt: Int64
        public var expand: [String]?
        public var metadata: Stripe.Change<[String: String]>?

        public init(failedAt: Int64, expand: [String]? = nil, metadata: Stripe.Change<[String: String]>? = nil) {
            self.failedAt = failedAt
            self.expand = expand
            self.metadata = metadata
        }
    }
}

extension StripeContracts6.PaymentRecords.Request {
    public struct ReportPaymentAttemptGuaranteedHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentRecords.Request {
    @Form(keys: .snake)
    public struct ReportPaymentAttemptGuaranteed: Hashable, Sendable, Form.Coded {
        public var guaranteedAt: Int64
        public var expand: [String]?
        public var metadata: Stripe.Change<[String: String]>?

        public init(guaranteedAt: Int64, expand: [String]? = nil, metadata: Stripe.Change<[String: String]>? = nil) {
            self.guaranteedAt = guaranteedAt
            self.expand = expand
            self.metadata = metadata
        }
    }
}

extension StripeContracts6.PaymentRecords.Request {
    public struct ReportPaymentAttemptInformationalHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentRecords.Request {
    @Form(keys: .snake)
    public struct ReportPaymentAttemptInformational: Hashable, Sendable, Form.Coded {
        public var customerDetails: StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptInformational.CustomerDetails?
        public var description: Stripe.Change<String>?
        public var expand: [String]?
        public var metadata: Stripe.Change<[String: String]>?
        public var shippingDetails: Stripe.Change<StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptInformational.ShippingDetails>?

        public init(
            customerDetails: StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptInformational.CustomerDetails? = nil,
            description: Stripe.Change<String>? = nil,
            expand: [String]? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            shippingDetails: Stripe.Change<StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptInformational.ShippingDetails>? = nil
        ) {
            self.customerDetails = customerDetails
            self.description = description
            self.expand = expand
            self.metadata = metadata
            self.shippingDetails = shippingDetails
        }
    }
}

extension StripeContracts6.PaymentRecords.Request {
    public struct ReportRefundHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentRecords.Request {
    @Form(keys: .snake)
    public struct ReportRefund: Hashable, Sendable, Form.Coded {
        public let outcome: StripeContracts6.PaymentRecords.Request.ReportRefund.Outcome
        public var processorDetails: StripeContracts6.PaymentRecords.Request.ReportRefund.ProcessorDetails
        public var amount: StripeContracts6.PaymentRecords.Request.ReportRefund.Amount?
        public var expand: [String]?
        public var initiatedAt: Int64?
        public var metadata: Stripe.Change<[String: String]>?
        public var refunded: StripeContracts6.PaymentRecords.Request.ReportRefund.Refunded?

        public init(
            processorDetails: StripeContracts6.PaymentRecords.Request.ReportRefund.ProcessorDetails,
            amount: StripeContracts6.PaymentRecords.Request.ReportRefund.Amount? = nil,
            expand: [String]? = nil,
            initiatedAt: Int64? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            refunded: StripeContracts6.PaymentRecords.Request.ReportRefund.Refunded? = nil
        ) {
            self.processorDetails = processorDetails
            self.amount = amount
            self.expand = expand
            self.initiatedAt = initiatedAt
            self.metadata = metadata
            self.refunded = refunded
            self.outcome = .refunded
        }

        private init(
            outcome: StripeContracts6.PaymentRecords.Request.ReportRefund.Outcome,
            processorDetails: StripeContracts6.PaymentRecords.Request.ReportRefund.ProcessorDetails,
            amount: StripeContracts6.PaymentRecords.Request.ReportRefund.Amount?,
            expand: [String]?,
            initiatedAt: Int64?,
            metadata: Stripe.Change<[String: String]>?,
            refunded: StripeContracts6.PaymentRecords.Request.ReportRefund.Refunded?
        ) {
            self.outcome = outcome
            self.processorDetails = processorDetails
            self.amount = amount
            self.expand = expand
            self.initiatedAt = initiatedAt
            self.metadata = metadata
            self.refunded = refunded
        }
    }
}

extension StripeContracts6.PaymentRecords {
    public enum Reply {}
}

extension StripeContracts6.PaymentRecords.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.PaymentRecord]
        public var hasMore: Bool
        public let object: StripeContracts6.PaymentRecords.Reply.List.Object
        public var url: String

        public init(data: [Stripe.PaymentRecord], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.PaymentRecord], hasMore: Bool, object: StripeContracts6.PaymentRecords.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts6.PaymentRecords.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentRecords.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.Outcome {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.PaymentMethodDetails.BillingDetails {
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

extension StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.PaymentMethodDetails {
    @Form(keys: .snake)
    public struct BillingDetails: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.PaymentMethodDetails.BillingDetails.Address?
        public var email: String?
        public var name: String?
        public var phone: String?

        public init(
            address: StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.PaymentMethodDetails.BillingDetails.Address? = nil,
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

extension StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.PaymentMethodDetails {
    @Form(keys: .snake)
    public struct Custom: Hashable, Sendable, Form.Coded {
        public var displayName: String?
        public var type: String?

        public init(displayName: String? = nil, type: String? = nil) {
            self.displayName = displayName
            self.type = type
        }
    }
}

extension StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.ShippingDetails {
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

extension StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt {
    @Form(keys: .snake)
    public struct Canceled: Hashable, Sendable, Form.Coded {
        public var canceledAt: Int64

        public init(canceledAt: Int64) {
            self.canceledAt = canceledAt
        }
    }
}

extension StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt {
    @Form(keys: .snake)
    public struct Failed: Hashable, Sendable, Form.Coded {
        public var failedAt: Int64

        public init(failedAt: Int64) {
            self.failedAt = failedAt
        }
    }
}

extension StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt {
    @Form(keys: .snake)
    public struct Guaranteed: Hashable, Sendable, Form.Coded {
        public var guaranteedAt: Int64

        public init(guaranteedAt: Int64) {
            self.guaranteedAt = guaranteedAt
        }
    }
}

extension StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt {
    public enum Outcome: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case canceled
        case failed
        case guaranteed
    }
}

extension StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt {
    @Form(keys: .snake)
    public struct PaymentMethodDetails: Hashable, Sendable, Form.Coded {
        public var billingDetails: StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.PaymentMethodDetails.BillingDetails?
        public var custom: StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.PaymentMethodDetails.Custom?
        public var paymentMethod: String?
        public var type: String?

        public init(
            billingDetails: StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.PaymentMethodDetails.BillingDetails? = nil,
            custom: StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.PaymentMethodDetails.Custom? = nil,
            paymentMethod: String? = nil,
            type: String? = nil
        ) {
            self.billingDetails = billingDetails
            self.custom = custom
            self.paymentMethod = paymentMethod
            self.type = type
        }
    }
}

extension StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt {
    @Form(keys: .snake)
    public struct ShippingDetails: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.ShippingDetails.Address?
        public var name: String?
        public var phone: String?

        public init(address: StripeContracts6.PaymentRecords.Request.ReportPaymentAttempt.ShippingDetails.Address? = nil, name: String? = nil, phone: String? = nil) {
            self.address = address
            self.name = name
            self.phone = phone
        }
    }
}

extension StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptCanceledHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptCanceledHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptFailedHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptFailedHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptGuaranteedHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptGuaranteedHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptInformationalHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptInformationalHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptInformational.ShippingDetails {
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

extension StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptInformational {
    @Form(keys: .snake)
    public struct CustomerDetails: Hashable, Sendable, Form.Coded {
        public var customer: String?
        public var email: String?
        public var name: String?
        public var phone: String?

        public init(customer: String? = nil, email: String? = nil, name: String? = nil, phone: String? = nil) {
            self.customer = customer
            self.email = email
            self.name = name
            self.phone = phone
        }
    }
}

extension StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptInformational {
    @Form(keys: .snake)
    public struct ShippingDetails: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptInformational.ShippingDetails.Address?
        public var name: String?
        public var phone: String?

        public init(address: StripeContracts6.PaymentRecords.Request.ReportPaymentAttemptInformational.ShippingDetails.Address? = nil, name: String? = nil, phone: String? = nil) {
            self.address = address
            self.name = name
            self.phone = phone
        }
    }
}

extension StripeContracts6.PaymentRecords.Request.ReportRefundHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.PaymentRecords.Request.ReportRefundHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentRecords.Request.ReportRefund.Outcome {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentRecords.Request.ReportRefund.ProcessorDetails.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentRecords.Request.ReportRefund.ProcessorDetails {
    @Form(keys: .snake)
    public struct Custom: Hashable, Sendable, Form.Coded {
        public var refundReference: String

        public init(refundReference: String) {
            self.refundReference = refundReference
        }
    }
}

extension StripeContracts6.PaymentRecords.Request.ReportRefund.ProcessorDetails {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case custom
    }
}

extension StripeContracts6.PaymentRecords.Request.ReportRefund {
    @Form(keys: .snake)
    public struct Amount: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var value: Int64

        public init(currency: Coder::Coder.Text<ISO.`4217`.Code>, value: Int64) {
            self.currency = currency
            self.value = value
        }
    }
}

extension StripeContracts6.PaymentRecords.Request.ReportRefund {
    public enum Outcome: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case refunded
    }
}

extension StripeContracts6.PaymentRecords.Request.ReportRefund {
    @Form(keys: .snake)
    public struct ProcessorDetails: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts6.PaymentRecords.Request.ReportRefund.ProcessorDetails.TypeValue
        public var custom: StripeContracts6.PaymentRecords.Request.ReportRefund.ProcessorDetails.Custom?

        public init(custom: StripeContracts6.PaymentRecords.Request.ReportRefund.ProcessorDetails.Custom? = nil) {
            self.custom = custom
            self.type = .custom
        }

        private init(type: StripeContracts6.PaymentRecords.Request.ReportRefund.ProcessorDetails.TypeValue, custom: StripeContracts6.PaymentRecords.Request.ReportRefund.ProcessorDetails.Custom?) {
            self.type = type
            self.custom = custom
        }
    }
}

extension StripeContracts6.PaymentRecords.Request.ReportRefund {
    @Form(keys: .snake)
    public struct Refunded: Hashable, Sendable, Form.Coded {
        public var refundedAt: Int64

        public init(refundedAt: Int64) {
            self.refundedAt = refundedAt
        }
    }
}
