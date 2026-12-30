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

extension StripeContracts6.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentEvaluations: PaymentEvaluations.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: StripeContracts6.Radar.PaymentEvaluations.Request.CreateHeaders,
                _ request: StripeContracts6.Radar.PaymentEvaluations.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.RadarPaymentEvaluation
        }
    }
}

extension StripeContracts6.Radar.PaymentEvaluations: HTTP.Interface {}

extension StripeContracts6.Radar.PaymentEvaluations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/radar/payment_evaluations"
        HTTP.Header.record(StripeContracts6.Radar.PaymentEvaluations.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts6.Radar.PaymentEvaluations.Request.Create.self)
    }
}

extension StripeContracts6.Radar.PaymentEvaluations {
    public enum Request {}
}

extension StripeContracts6.Radar.PaymentEvaluations.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Radar.PaymentEvaluations.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var customerDetails: StripeContracts6.Radar.PaymentEvaluations.Request.Create.CustomerDetails
        public var paymentDetails: StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails
        public var clientDeviceMetadataDetails: StripeContracts6.Radar.PaymentEvaluations.Request.Create.ClientDeviceMetadataDetails?
        public var expand: [String]?
        public var metadata: [String: String]?
        public var requestedSignals: [StripeContracts6.Radar.PaymentEvaluations.Request.Create.RequestedSignals]?

        public init(
            customerDetails: StripeContracts6.Radar.PaymentEvaluations.Request.Create.CustomerDetails,
            paymentDetails: StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails,
            clientDeviceMetadataDetails: StripeContracts6.Radar.PaymentEvaluations.Request.Create.ClientDeviceMetadataDetails? = nil,
            expand: [String]? = nil,
            metadata: [String: String]? = nil,
            requestedSignals: [StripeContracts6.Radar.PaymentEvaluations.Request.Create.RequestedSignals]? = nil
        ) {
            self.customerDetails = customerDetails
            self.paymentDetails = paymentDetails
            self.clientDeviceMetadataDetails = clientDeviceMetadataDetails
            self.expand = expand
            self.metadata = metadata
            self.requestedSignals = requestedSignals
        }
    }
}

extension StripeContracts6.Radar.PaymentEvaluations.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.Radar.PaymentEvaluations.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails.MoneyMovementDetails.Card.CustomerPresence {
    public var description: String { rawValue }
}

extension StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails.MoneyMovementDetails.Card.PaymentType {
    public var description: String { rawValue }
}

extension StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails.MoneyMovementDetails.Card {
    public enum CustomerPresence: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails.MoneyMovementDetails.Card {
    public enum PaymentType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneOff = "one_off"
        case recurring
        case setupOneOff = "setup_one_off"
        case setupRecurring = "setup_recurring"
    }
}

extension StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails.MoneyMovementDetails.MoneyMovementType {
    public var description: String { rawValue }
}

extension StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails.MoneyMovementDetails {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var customerPresence: StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails.MoneyMovementDetails.Card.CustomerPresence?
        public var paymentType: StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails.MoneyMovementDetails.Card.PaymentType?

        public init(
            customerPresence: StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails.MoneyMovementDetails.Card.CustomerPresence? = nil,
            paymentType: StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails.MoneyMovementDetails.Card.PaymentType? = nil
        ) {
            self.customerPresence = customerPresence
            self.paymentType = paymentType
        }
    }
}

extension StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails.MoneyMovementDetails {
    public enum MoneyMovementType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case card
    }
}

extension StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails.PaymentMethodDetails.BillingDetails {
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

extension StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails.PaymentMethodDetails {
    @Form(keys: .snake)
    public struct BillingDetails: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails.PaymentMethodDetails.BillingDetails.Address?
        public var email: String?
        public var name: String?
        public var phone: String?

        public init(
            address: StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails.PaymentMethodDetails.BillingDetails.Address? = nil,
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

extension StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails.ShippingDetails {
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

extension StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails {
    @Form(keys: .snake)
    public struct MoneyMovementDetails: Hashable, Sendable, Form.Coded {
        public let moneyMovementType: StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails.MoneyMovementDetails.MoneyMovementType
        public var card: StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails.MoneyMovementDetails.Card?

        public init(card: StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails.MoneyMovementDetails.Card? = nil) {
            self.card = card
            self.moneyMovementType = .card
        }

        private init(
            moneyMovementType: StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails.MoneyMovementDetails.MoneyMovementType,
            card: StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails.MoneyMovementDetails.Card?
        ) {
            self.moneyMovementType = moneyMovementType
            self.card = card
        }
    }
}

extension StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails {
    @Form(keys: .snake)
    public struct PaymentMethodDetails: Hashable, Sendable, Form.Coded {
        public var paymentMethod: String
        public var billingDetails: StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails.PaymentMethodDetails.BillingDetails?

        public init(paymentMethod: String, billingDetails: StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails.PaymentMethodDetails.BillingDetails? = nil) {
            self.paymentMethod = paymentMethod
            self.billingDetails = billingDetails
        }
    }
}

extension StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails {
    @Form(keys: .snake)
    public struct ShippingDetails: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails.ShippingDetails.Address?
        public var name: String?
        public var phone: String?

        public init(address: StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails.ShippingDetails.Address? = nil, name: String? = nil, phone: String? = nil) {
            self.address = address
            self.name = name
            self.phone = phone
        }
    }
}

extension StripeContracts6.Radar.PaymentEvaluations.Request.Create.RequestedSignals {
    public var description: String { rawValue }
}

extension StripeContracts6.Radar.PaymentEvaluations.Request.Create {
    @Form(keys: .snake)
    public struct ClientDeviceMetadataDetails: Hashable, Sendable, Form.Coded {
        public var radarSession: String

        public init(radarSession: String) {
            self.radarSession = radarSession
        }
    }
}

extension StripeContracts6.Radar.PaymentEvaluations.Request.Create {
    @Form(keys: .snake)
    public struct CustomerDetails: Hashable, Sendable, Form.Coded {
        public var customer: String?
        public var customerAccount: String?
        public var email: String?
        public var name: String?
        public var phone: String?

        public init(customer: String? = nil, customerAccount: String? = nil, email: String? = nil, name: String? = nil, phone: String? = nil) {
            self.customer = customer
            self.customerAccount = customerAccount
            self.email = email
            self.name = name
            self.phone = phone
        }
    }
}

extension StripeContracts6.Radar.PaymentEvaluations.Request.Create {
    @Form(keys: .snake)
    public struct PaymentDetails: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var paymentMethodDetails: StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails.PaymentMethodDetails
        public var description: String?
        public var moneyMovementDetails: StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails.MoneyMovementDetails?
        public var shippingDetails: StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails.ShippingDetails?
        public var statementDescriptor: String?

        public init(
            amount: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            paymentMethodDetails: StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails.PaymentMethodDetails,
            description: String? = nil,
            moneyMovementDetails: StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails.MoneyMovementDetails? = nil,
            shippingDetails: StripeContracts6.Radar.PaymentEvaluations.Request.Create.PaymentDetails.ShippingDetails? = nil,
            statementDescriptor: String? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.paymentMethodDetails = paymentMethodDetails
            self.description = description
            self.moneyMovementDetails = moneyMovementDetails
            self.shippingDetails = shippingDetails
            self.statementDescriptor = statementDescriptor
        }
    }
}

extension StripeContracts6.Radar.PaymentEvaluations.Request.Create {
    public enum RequestedSignals: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bot
        case cardTesting = "card_testing"
        case earlyFraudWarning = "early_fraud_warning"
        case fraudulentDispute = "fraudulent_dispute"
        case fraudulentPayment = "fraudulent_payment"
    }
}
