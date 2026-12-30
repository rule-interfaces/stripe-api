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
public import Stripe_Types_6

extension StripeContracts3.BillingPortal {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: StripeContracts3.BillingPortal.Sessions.Request.CreateHeaders,
                _ request: StripeContracts3.BillingPortal.Sessions.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.BillingPortalSession
        }
    }
}

extension StripeContracts3.BillingPortal.Sessions: HTTP.Interface {}

extension StripeContracts3.BillingPortal.Sessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing_portal/sessions"
        HTTP.Header.record(StripeContracts3.BillingPortal.Sessions.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts3.BillingPortal.Sessions.Request.Create.self)
    }
}

extension StripeContracts3.BillingPortal.Sessions {
    public enum Request {}
}

extension StripeContracts3.BillingPortal.Sessions.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.BillingPortal.Sessions.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var afterExpiration: StripeContracts3.BillingPortal.Sessions.Request.Create.AfterExpiration?
        public var configuration: String?
        public var customer: String?
        public var customerAccount: String?
        public var expand: [String]?
        public var flowData: StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData?
        public var locale: StripeContracts3.BillingPortal.Sessions.Request.Create.Locale?
        public var onBehalfOf: String?
        public var returnUrl: String?

        public init(
            afterExpiration: StripeContracts3.BillingPortal.Sessions.Request.Create.AfterExpiration? = nil,
            configuration: String? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            expand: [String]? = nil,
            flowData: StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData? = nil,
            locale: StripeContracts3.BillingPortal.Sessions.Request.Create.Locale? = nil,
            onBehalfOf: String? = nil,
            returnUrl: String? = nil
        ) {
            self.afterExpiration = afterExpiration
            self.configuration = configuration
            self.customer = customer
            self.customerAccount = customerAccount
            self.expand = expand
            self.flowData = flowData
            self.locale = locale
            self.onBehalfOf = onBehalfOf
            self.returnUrl = returnUrl
        }
    }
}

extension StripeContracts3.BillingPortal.Sessions.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.BillingPortal.Sessions.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.BillingPortal.Sessions.Request.Create.AfterExpiration.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts3.BillingPortal.Sessions.Request.Create.AfterExpiration {
    @Form(keys: .snake)
    public struct CustomerLogin: Hashable, Sendable, Form.Coded {
        public var expiresAt: Int64?

        public init(expiresAt: Int64? = nil) {
            self.expiresAt = expiresAt
        }
    }
}

extension StripeContracts3.BillingPortal.Sessions.Request.Create.AfterExpiration {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customerLogin = "customer_login"
    }
}

extension StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.AfterCompletion.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.AfterCompletion {
    @Form(keys: .snake)
    public struct HostedConfirmation: Hashable, Sendable, Form.Coded {
        public var customMessage: String?

        public init(customMessage: String? = nil) {
            self.customMessage = customMessage
        }
    }
}

extension StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.AfterCompletion {
    @Form(keys: .snake)
    public struct Redirect: Hashable, Sendable, Form.Coded {
        public var returnUrl: String

        public init(returnUrl: String) {
            self.returnUrl = returnUrl
        }
    }
}

extension StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.AfterCompletion {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hostedConfirmation = "hosted_confirmation"
        case portalHomepage = "portal_homepage"
        case redirect
    }
}

extension StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.SubscriptionCancel.Retention.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.SubscriptionCancel.Retention {
    @Form(keys: .snake)
    public struct CouponOffer: Hashable, Sendable, Form.Coded {
        public var coupon: String

        public init(coupon: String) {
            self.coupon = coupon
        }
    }
}

extension StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.SubscriptionCancel.Retention {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case couponOffer = "coupon_offer"
    }
}

extension StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.SubscriptionCancel {
    @Form(keys: .snake)
    public struct Retention: Hashable, Sendable, Form.Coded {
        public var couponOffer: StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.SubscriptionCancel.Retention.CouponOffer
        public let type: StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.SubscriptionCancel.Retention.TypeValue

        public init(couponOffer: StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.SubscriptionCancel.Retention.CouponOffer) {
            self.couponOffer = couponOffer
            self.type = .couponOffer
        }

        private init(
            couponOffer: StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.SubscriptionCancel.Retention.CouponOffer,
            type: StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.SubscriptionCancel.Retention.TypeValue
        ) {
            self.couponOffer = couponOffer
            self.type = type
        }
    }
}

extension StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.SubscriptionUpdateConfirm {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var coupon: String?
        public var promotionCode: String?

        public init(coupon: String? = nil, promotionCode: String? = nil) {
            self.coupon = coupon
            self.promotionCode = promotionCode
        }
    }
}

extension StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.SubscriptionUpdateConfirm {
    @Form(keys: .snake)
    public struct Items: Hashable, Sendable, Form.Coded {
        public var id: String
        public var price: String?
        public var quantity: Int64?

        public init(id: String, price: String? = nil, quantity: Int64? = nil) {
            self.id = id
            self.price = price
            self.quantity = quantity
        }
    }
}

extension StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData {
    @Form(keys: .snake)
    public struct AfterCompletion: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.AfterCompletion.TypeValue
        public var hostedConfirmation: StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.AfterCompletion.HostedConfirmation?
        public var redirect: StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.AfterCompletion.Redirect?

        public init(
            type: StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.AfterCompletion.TypeValue,
            hostedConfirmation: StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.AfterCompletion.HostedConfirmation? = nil,
            redirect: StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.AfterCompletion.Redirect? = nil
        ) {
            self.type = type
            self.hostedConfirmation = hostedConfirmation
            self.redirect = redirect
        }
    }
}

extension StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData {
    @Form(keys: .snake)
    public struct SubscriptionCancel: Hashable, Sendable, Form.Coded {
        public var subscription: String
        public var retention: StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.SubscriptionCancel.Retention?

        public init(subscription: String, retention: StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.SubscriptionCancel.Retention? = nil) {
            self.subscription = subscription
            self.retention = retention
        }
    }
}

extension StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData {
    @Form(keys: .snake)
    public struct SubscriptionPause: Hashable, Sendable, Form.Coded {
        public var subscription: String

        public init(subscription: String) {
            self.subscription = subscription
        }
    }
}

extension StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData {
    @Form(keys: .snake)
    public struct SubscriptionUpdate: Hashable, Sendable, Form.Coded {
        public var subscription: String

        public init(subscription: String) {
            self.subscription = subscription
        }
    }
}

extension StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData {
    @Form(keys: .snake)
    public struct SubscriptionUpdateConfirm: Hashable, Sendable, Form.Coded {
        public var items: [StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.SubscriptionUpdateConfirm.Items]
        public var subscription: String
        public var discounts: [StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.SubscriptionUpdateConfirm.Discounts]?

        public init(
            items: [StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.SubscriptionUpdateConfirm.Items],
            subscription: String,
            discounts: [StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.SubscriptionUpdateConfirm.Discounts]? = nil
        ) {
            self.items = items
            self.subscription = subscription
            self.discounts = discounts
        }
    }
}

extension StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customerUpdate = "customer_update"
        case paymentMethodUpdate = "payment_method_update"
        case subscriptionCancel = "subscription_cancel"
        case subscriptionPause = "subscription_pause"
        case subscriptionUpdate = "subscription_update"
        case subscriptionUpdateConfirm = "subscription_update_confirm"
    }
}

extension StripeContracts3.BillingPortal.Sessions.Request.Create.Locale {
    public var description: String { rawValue }
}

extension StripeContracts3.BillingPortal.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct AfterExpiration: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts3.BillingPortal.Sessions.Request.Create.AfterExpiration.TypeValue
        public var customerLogin: StripeContracts3.BillingPortal.Sessions.Request.Create.AfterExpiration.CustomerLogin?

        public init(customerLogin: StripeContracts3.BillingPortal.Sessions.Request.Create.AfterExpiration.CustomerLogin? = nil) {
            self.customerLogin = customerLogin
            self.type = .customerLogin
        }

        private init(
            type: StripeContracts3.BillingPortal.Sessions.Request.Create.AfterExpiration.TypeValue,
            customerLogin: StripeContracts3.BillingPortal.Sessions.Request.Create.AfterExpiration.CustomerLogin?
        ) {
            self.type = type
            self.customerLogin = customerLogin
        }
    }
}

extension StripeContracts3.BillingPortal.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct FlowData: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.TypeValue
        public var afterCompletion: StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.AfterCompletion?
        public var subscriptionCancel: StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.SubscriptionCancel?
        public var subscriptionPause: StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.SubscriptionPause?
        public var subscriptionUpdate: StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.SubscriptionUpdate?
        public var subscriptionUpdateConfirm: StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.SubscriptionUpdateConfirm?

        public init(
            type: StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.TypeValue,
            afterCompletion: StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.AfterCompletion? = nil,
            subscriptionCancel: StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.SubscriptionCancel? = nil,
            subscriptionPause: StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.SubscriptionPause? = nil,
            subscriptionUpdate: StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.SubscriptionUpdate? = nil,
            subscriptionUpdateConfirm: StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData.SubscriptionUpdateConfirm? = nil
        ) {
            self.type = type
            self.afterCompletion = afterCompletion
            self.subscriptionCancel = subscriptionCancel
            self.subscriptionPause = subscriptionPause
            self.subscriptionUpdate = subscriptionUpdate
            self.subscriptionUpdateConfirm = subscriptionUpdateConfirm
        }
    }
}

extension StripeContracts3.BillingPortal.Sessions.Request.Create {
    public enum Locale: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case auto
        case bg
        case cs
        case da
        case de
        case el
        case en
        case enAu = "en-AU"
        case enCa = "en-CA"
        case enGb = "en-GB"
        case enIe = "en-IE"
        case enIn = "en-IN"
        case enNz = "en-NZ"
        case enSg = "en-SG"
        case es
        case es419 = "es-419"
        case et
        case fi
        case fil
        case fr
        case frCa = "fr-CA"
        case hr
        case hu
        case id
        case it
        case ja
        case ko
        case lt
        case lv
        case ms
        case mt
        case nb
        case nl
        case pl
        case pt
        case ptBr = "pt-BR"
        case ro
        case ru
        case sk
        case sl
        case sv
        case th
        case tr
        case vi
        case zh
        case zhHk = "zh-HK"
        case zhTw = "zh-TW"
    }
}
