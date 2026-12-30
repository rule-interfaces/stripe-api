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
public import Stripe_Types_7

extension StripeContracts6.PaymentRecords {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ReportPayment: ReportPayment.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: StripeContracts6.PaymentRecords.ReportPayment.Request.CreateHeaders,
                _ request: StripeContracts6.PaymentRecords.ReportPayment.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.PaymentRecord
        }
    }
}

extension StripeContracts6.PaymentRecords.ReportPayment: HTTP.Interface {}

extension StripeContracts6.PaymentRecords.ReportPayment.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payment_records/report_payment"
        HTTP.Header.record(StripeContracts6.PaymentRecords.ReportPayment.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts6.PaymentRecords.ReportPayment.Request.Create.self)
    }
}

extension StripeContracts6.PaymentRecords.ReportPayment {
    public enum Request {}
}

extension StripeContracts6.PaymentRecords.ReportPayment.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentRecords.ReportPayment.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var amountRequested: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.AmountRequested
        public var initiatedAt: Int64
        public var paymentMethodDetails: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.PaymentMethodDetails
        public var canceled: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.Canceled?
        public var customerDetails: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.CustomerDetails?
        public var customerPresence: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.CustomerPresence?
        public var description: String?
        public var expand: [String]?
        public var failed: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.Failed?
        public var guaranteed: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.Guaranteed?
        public var metadata: Stripe.Change<[String: String]>?
        public var outcome: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.Outcome?
        public var processorDetails: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.ProcessorDetails?
        public var shippingDetails: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.ShippingDetails?

        @inline(never)
        public init(
            amountRequested: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.AmountRequested,
            initiatedAt: Int64,
            paymentMethodDetails: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.PaymentMethodDetails,
            canceled: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.Canceled? = nil,
            customerDetails: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.CustomerDetails? = nil,
            customerPresence: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.CustomerPresence? = nil,
            description: String? = nil,
            expand: [String]? = nil,
            failed: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.Failed? = nil,
            guaranteed: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.Guaranteed? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            outcome: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.Outcome? = nil,
            processorDetails: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.ProcessorDetails? = nil,
            shippingDetails: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.ShippingDetails? = nil
        ) {
            self.amountRequested = amountRequested
            self.initiatedAt = initiatedAt
            self.paymentMethodDetails = paymentMethodDetails
            self.canceled = canceled
            self.customerDetails = customerDetails
            self.customerPresence = customerPresence
            self.description = description
            self.expand = expand
            self.failed = failed
            self.guaranteed = guaranteed
            self.metadata = metadata
            self.outcome = outcome
            self.processorDetails = processorDetails
            self.shippingDetails = shippingDetails
        }
    }
}

extension StripeContracts6.PaymentRecords.ReportPayment.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.PaymentRecords.ReportPayment.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentRecords.ReportPayment.Request.Create.CustomerPresence {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentRecords.ReportPayment.Request.Create.Outcome {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentRecords.ReportPayment.Request.Create.PaymentMethodDetails.BillingDetails {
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

extension StripeContracts6.PaymentRecords.ReportPayment.Request.Create.PaymentMethodDetails {
    @Form(keys: .snake)
    public struct BillingDetails: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.PaymentMethodDetails.BillingDetails.Address?
        public var email: String?
        public var name: String?
        public var phone: String?

        public init(
            address: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.PaymentMethodDetails.BillingDetails.Address? = nil,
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

extension StripeContracts6.PaymentRecords.ReportPayment.Request.Create.PaymentMethodDetails {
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

extension StripeContracts6.PaymentRecords.ReportPayment.Request.Create.ProcessorDetails.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentRecords.ReportPayment.Request.Create.ProcessorDetails {
    @Form(keys: .snake)
    public struct Custom: Hashable, Sendable, Form.Coded {
        public var paymentReference: String

        public init(paymentReference: String) {
            self.paymentReference = paymentReference
        }
    }
}

extension StripeContracts6.PaymentRecords.ReportPayment.Request.Create.ProcessorDetails {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case custom
    }
}

extension StripeContracts6.PaymentRecords.ReportPayment.Request.Create.ShippingDetails {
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

extension StripeContracts6.PaymentRecords.ReportPayment.Request.Create {
    @Form(keys: .snake)
    public struct AmountRequested: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var value: Int64

        public init(currency: Coder::Coder.Text<ISO.`4217`.Code>, value: Int64) {
            self.currency = currency
            self.value = value
        }
    }
}

extension StripeContracts6.PaymentRecords.ReportPayment.Request.Create {
    @Form(keys: .snake)
    public struct Canceled: Hashable, Sendable, Form.Coded {
        public var canceledAt: Int64

        public init(canceledAt: Int64) {
            self.canceledAt = canceledAt
        }
    }
}

extension StripeContracts6.PaymentRecords.ReportPayment.Request.Create {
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

extension StripeContracts6.PaymentRecords.ReportPayment.Request.Create {
    public enum CustomerPresence: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts6.PaymentRecords.ReportPayment.Request.Create {
    @Form(keys: .snake)
    public struct Failed: Hashable, Sendable, Form.Coded {
        public var failedAt: Int64

        public init(failedAt: Int64) {
            self.failedAt = failedAt
        }
    }
}

extension StripeContracts6.PaymentRecords.ReportPayment.Request.Create {
    @Form(keys: .snake)
    public struct Guaranteed: Hashable, Sendable, Form.Coded {
        public var guaranteedAt: Int64

        public init(guaranteedAt: Int64) {
            self.guaranteedAt = guaranteedAt
        }
    }
}

extension StripeContracts6.PaymentRecords.ReportPayment.Request.Create {
    public enum Outcome: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case canceled
        case failed
        case guaranteed
    }
}

extension StripeContracts6.PaymentRecords.ReportPayment.Request.Create {
    @Form(keys: .snake)
    public struct PaymentMethodDetails: Hashable, Sendable, Form.Coded {
        public var billingDetails: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.PaymentMethodDetails.BillingDetails?
        public var custom: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.PaymentMethodDetails.Custom?
        public var paymentMethod: String?
        public var type: String?

        public init(
            billingDetails: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.PaymentMethodDetails.BillingDetails? = nil,
            custom: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.PaymentMethodDetails.Custom? = nil,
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

extension StripeContracts6.PaymentRecords.ReportPayment.Request.Create {
    @Form(keys: .snake)
    public struct ProcessorDetails: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.ProcessorDetails.TypeValue
        public var custom: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.ProcessorDetails.Custom?

        public init(custom: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.ProcessorDetails.Custom? = nil) {
            self.custom = custom
            self.type = .custom
        }

        private init(
            type: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.ProcessorDetails.TypeValue,
            custom: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.ProcessorDetails.Custom?
        ) {
            self.type = type
            self.custom = custom
        }
    }
}

extension StripeContracts6.PaymentRecords.ReportPayment.Request.Create {
    @Form(keys: .snake)
    public struct ShippingDetails: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.ShippingDetails.Address?
        public var name: String?
        public var phone: String?

        public init(address: StripeContracts6.PaymentRecords.ReportPayment.Request.Create.ShippingDetails.Address? = nil, name: String? = nil, phone: String? = nil) {
            self.address = address
            self.name = name
            self.phone = phone
        }
    }
}
