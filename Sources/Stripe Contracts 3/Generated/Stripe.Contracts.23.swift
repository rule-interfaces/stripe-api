import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Stripe_Types
public import Stripe_Types_7

extension StripeContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomerSessions: CustomerSessions.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: StripeContracts3.CustomerSessions.Request.CreateHeaders,
                _ request: StripeContracts3.CustomerSessions.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.CustomerSession
        }
    }
}

extension StripeContracts3.CustomerSessions: HTTP.Interface {}

extension StripeContracts3.CustomerSessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/customer_sessions"
        HTTP.Header.record(StripeContracts3.CustomerSessions.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts3.CustomerSessions.Request.Create.self)
    }
}

extension StripeContracts3.CustomerSessions {
    public enum Request {}
}

extension StripeContracts3.CustomerSessions.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.CustomerSessions.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var components: StripeContracts3.CustomerSessions.Request.Create.Components
        public var customer: String?
        public var customerAccount: String?
        public var expand: [String]?

        public init(components: StripeContracts3.CustomerSessions.Request.Create.Components, customer: String? = nil, customerAccount: String? = nil, expand: [String]? = nil) {
            self.components = components
            self.customer = customer
            self.customerAccount = customerAccount
            self.expand = expand
        }
    }
}

extension StripeContracts3.CustomerSessions.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.CustomerSessions.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components.CustomerSheet.Features.PaymentMethodAllowRedisplayFilters {
    public var description: String { rawValue }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components.CustomerSheet.Features.PaymentMethodRemove {
    public var description: String { rawValue }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components.CustomerSheet.Features {
    public enum PaymentMethodAllowRedisplayFilters: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case limited
        case unspecified
    }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components.CustomerSheet.Features {
    public enum PaymentMethodRemove: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case disabled
        case enabled
    }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components.CustomerSheet {
    @Form(keys: .snake)
    public struct Features: Hashable, Sendable, Form.Coded {
        public var paymentMethodAllowRedisplayFilters: [StripeContracts3.CustomerSessions.Request.Create.Components.CustomerSheet.Features.PaymentMethodAllowRedisplayFilters]?
        public var paymentMethodRemove: StripeContracts3.CustomerSessions.Request.Create.Components.CustomerSheet.Features.PaymentMethodRemove?

        public init(
            paymentMethodAllowRedisplayFilters: [StripeContracts3.CustomerSessions.Request.Create.Components.CustomerSheet.Features.PaymentMethodAllowRedisplayFilters]? = nil,
            paymentMethodRemove: StripeContracts3.CustomerSessions.Request.Create.Components.CustomerSheet.Features.PaymentMethodRemove? = nil
        ) {
            self.paymentMethodAllowRedisplayFilters = paymentMethodAllowRedisplayFilters
            self.paymentMethodRemove = paymentMethodRemove
        }
    }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components.MobilePaymentElement.Features.PaymentMethodAllowRedisplayFilters {
    public var description: String { rawValue }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components.MobilePaymentElement.Features.PaymentMethodRedisplay {
    public var description: String { rawValue }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components.MobilePaymentElement.Features.PaymentMethodRemove {
    public var description: String { rawValue }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components.MobilePaymentElement.Features.PaymentMethodSave {
    public var description: String { rawValue }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components.MobilePaymentElement.Features.PaymentMethodSaveAllowRedisplayOverride {
    public var description: String { rawValue }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components.MobilePaymentElement.Features {
    public enum PaymentMethodAllowRedisplayFilters: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case limited
        case unspecified
    }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components.MobilePaymentElement.Features {
    public enum PaymentMethodRedisplay: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case disabled
        case enabled
    }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components.MobilePaymentElement.Features {
    public enum PaymentMethodRemove: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case disabled
        case enabled
    }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components.MobilePaymentElement.Features {
    public enum PaymentMethodSave: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case disabled
        case enabled
    }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components.MobilePaymentElement.Features {
    public enum PaymentMethodSaveAllowRedisplayOverride: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case limited
        case unspecified
    }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components.MobilePaymentElement {
    @Form(keys: .snake)
    public struct Features: Hashable, Sendable, Form.Coded {
        public var paymentMethodAllowRedisplayFilters: [StripeContracts3.CustomerSessions.Request.Create.Components.MobilePaymentElement.Features.PaymentMethodAllowRedisplayFilters]?
        public var paymentMethodRedisplay: StripeContracts3.CustomerSessions.Request.Create.Components.MobilePaymentElement.Features.PaymentMethodRedisplay?
        public var paymentMethodRemove: StripeContracts3.CustomerSessions.Request.Create.Components.MobilePaymentElement.Features.PaymentMethodRemove?
        public var paymentMethodSave: StripeContracts3.CustomerSessions.Request.Create.Components.MobilePaymentElement.Features.PaymentMethodSave?
        public var paymentMethodSaveAllowRedisplayOverride: StripeContracts3.CustomerSessions.Request.Create.Components.MobilePaymentElement.Features.PaymentMethodSaveAllowRedisplayOverride?

        public init(
            paymentMethodAllowRedisplayFilters: [StripeContracts3.CustomerSessions.Request.Create.Components.MobilePaymentElement.Features.PaymentMethodAllowRedisplayFilters]? = nil,
            paymentMethodRedisplay: StripeContracts3.CustomerSessions.Request.Create.Components.MobilePaymentElement.Features.PaymentMethodRedisplay? = nil,
            paymentMethodRemove: StripeContracts3.CustomerSessions.Request.Create.Components.MobilePaymentElement.Features.PaymentMethodRemove? = nil,
            paymentMethodSave: StripeContracts3.CustomerSessions.Request.Create.Components.MobilePaymentElement.Features.PaymentMethodSave? = nil,
            paymentMethodSaveAllowRedisplayOverride: StripeContracts3.CustomerSessions.Request.Create.Components.MobilePaymentElement.Features.PaymentMethodSaveAllowRedisplayOverride? = nil
        ) {
            self.paymentMethodAllowRedisplayFilters = paymentMethodAllowRedisplayFilters
            self.paymentMethodRedisplay = paymentMethodRedisplay
            self.paymentMethodRemove = paymentMethodRemove
            self.paymentMethodSave = paymentMethodSave
            self.paymentMethodSaveAllowRedisplayOverride = paymentMethodSaveAllowRedisplayOverride
        }
    }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components.PaymentElement.Features.PaymentMethodAllowRedisplayFilters {
    public var description: String { rawValue }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components.PaymentElement.Features.PaymentMethodRedisplay {
    public var description: String { rawValue }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components.PaymentElement.Features.PaymentMethodRemove {
    public var description: String { rawValue }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components.PaymentElement.Features.PaymentMethodSave {
    public var description: String { rawValue }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components.PaymentElement.Features.PaymentMethodSaveUsage {
    public var description: String { rawValue }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components.PaymentElement.Features {
    public enum PaymentMethodAllowRedisplayFilters: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case limited
        case unspecified
    }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components.PaymentElement.Features {
    public enum PaymentMethodRedisplay: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case disabled
        case enabled
    }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components.PaymentElement.Features {
    public enum PaymentMethodRemove: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case disabled
        case enabled
    }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components.PaymentElement.Features {
    public enum PaymentMethodSave: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case disabled
        case enabled
    }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components.PaymentElement.Features {
    public enum PaymentMethodSaveUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components.PaymentElement {
    @Form(keys: .snake)
    public struct Features: Hashable, Sendable, Form.Coded {
        public var paymentMethodAllowRedisplayFilters: [StripeContracts3.CustomerSessions.Request.Create.Components.PaymentElement.Features.PaymentMethodAllowRedisplayFilters]?
        public var paymentMethodRedisplay: StripeContracts3.CustomerSessions.Request.Create.Components.PaymentElement.Features.PaymentMethodRedisplay?
        public var paymentMethodRedisplayLimit: Int64?
        public var paymentMethodRemove: StripeContracts3.CustomerSessions.Request.Create.Components.PaymentElement.Features.PaymentMethodRemove?
        public var paymentMethodSave: StripeContracts3.CustomerSessions.Request.Create.Components.PaymentElement.Features.PaymentMethodSave?
        public var paymentMethodSaveUsage: StripeContracts3.CustomerSessions.Request.Create.Components.PaymentElement.Features.PaymentMethodSaveUsage?

        public init(
            paymentMethodAllowRedisplayFilters: [StripeContracts3.CustomerSessions.Request.Create.Components.PaymentElement.Features.PaymentMethodAllowRedisplayFilters]? = nil,
            paymentMethodRedisplay: StripeContracts3.CustomerSessions.Request.Create.Components.PaymentElement.Features.PaymentMethodRedisplay? = nil,
            paymentMethodRedisplayLimit: Int64? = nil,
            paymentMethodRemove: StripeContracts3.CustomerSessions.Request.Create.Components.PaymentElement.Features.PaymentMethodRemove? = nil,
            paymentMethodSave: StripeContracts3.CustomerSessions.Request.Create.Components.PaymentElement.Features.PaymentMethodSave? = nil,
            paymentMethodSaveUsage: StripeContracts3.CustomerSessions.Request.Create.Components.PaymentElement.Features.PaymentMethodSaveUsage? = nil
        ) {
            self.paymentMethodAllowRedisplayFilters = paymentMethodAllowRedisplayFilters
            self.paymentMethodRedisplay = paymentMethodRedisplay
            self.paymentMethodRedisplayLimit = paymentMethodRedisplayLimit
            self.paymentMethodRemove = paymentMethodRemove
            self.paymentMethodSave = paymentMethodSave
            self.paymentMethodSaveUsage = paymentMethodSaveUsage
        }
    }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct ActiveEntitlements: Hashable, Sendable, Form.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct BuyButton: Hashable, Sendable, Form.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct CustomerPortal: Hashable, Sendable, Form.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct CustomerSheet: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var features: StripeContracts3.CustomerSessions.Request.Create.Components.CustomerSheet.Features?

        public init(enabled: Bool, features: StripeContracts3.CustomerSessions.Request.Create.Components.CustomerSheet.Features? = nil) {
            self.enabled = enabled
            self.features = features
        }
    }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct MobilePaymentElement: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var features: StripeContracts3.CustomerSessions.Request.Create.Components.MobilePaymentElement.Features?

        public init(enabled: Bool, features: StripeContracts3.CustomerSessions.Request.Create.Components.MobilePaymentElement.Features? = nil) {
            self.enabled = enabled
            self.features = features
        }
    }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct PaymentElement: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var features: StripeContracts3.CustomerSessions.Request.Create.Components.PaymentElement.Features?

        public init(enabled: Bool, features: StripeContracts3.CustomerSessions.Request.Create.Components.PaymentElement.Features? = nil) {
            self.enabled = enabled
            self.features = features
        }
    }
}

extension StripeContracts3.CustomerSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct PricingTable: Hashable, Sendable, Form.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension StripeContracts3.CustomerSessions.Request.Create {
    @Form(keys: .snake)
    public struct Components: Hashable, Sendable, Form.Coded {
        public var activeEntitlements: StripeContracts3.CustomerSessions.Request.Create.Components.ActiveEntitlements?
        public var buyButton: StripeContracts3.CustomerSessions.Request.Create.Components.BuyButton?
        public var customerPortal: StripeContracts3.CustomerSessions.Request.Create.Components.CustomerPortal?
        public var customerSheet: StripeContracts3.CustomerSessions.Request.Create.Components.CustomerSheet?
        public var mobilePaymentElement: StripeContracts3.CustomerSessions.Request.Create.Components.MobilePaymentElement?
        public var paymentElement: StripeContracts3.CustomerSessions.Request.Create.Components.PaymentElement?
        public var pricingTable: StripeContracts3.CustomerSessions.Request.Create.Components.PricingTable?

        public init(
            activeEntitlements: StripeContracts3.CustomerSessions.Request.Create.Components.ActiveEntitlements? = nil,
            buyButton: StripeContracts3.CustomerSessions.Request.Create.Components.BuyButton? = nil,
            customerPortal: StripeContracts3.CustomerSessions.Request.Create.Components.CustomerPortal? = nil,
            customerSheet: StripeContracts3.CustomerSessions.Request.Create.Components.CustomerSheet? = nil,
            mobilePaymentElement: StripeContracts3.CustomerSessions.Request.Create.Components.MobilePaymentElement? = nil,
            paymentElement: StripeContracts3.CustomerSessions.Request.Create.Components.PaymentElement? = nil,
            pricingTable: StripeContracts3.CustomerSessions.Request.Create.Components.PricingTable? = nil
        ) {
            self.activeEntitlements = activeEntitlements
            self.buyButton = buyButton
            self.customerPortal = customerPortal
            self.customerSheet = customerSheet
            self.mobilePaymentElement = mobilePaymentElement
            self.paymentElement = paymentElement
            self.pricingTable = pricingTable
        }
    }
}
