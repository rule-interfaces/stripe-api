public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_7

extension StripeContracts3.Customers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentMethods: PaymentMethods.Interface, Sendable {
        public protocol Interface {
            func list(customer: String, _ query: StripeContracts3.Customers.PaymentMethods.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts3.Customers.PaymentMethods.Reply.List
            func get(customer: String, paymentMethod: String, _ query: StripeContracts3.Customers.PaymentMethods.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.PaymentMethod
        }
    }
}

extension StripeContracts3.Customers.PaymentMethods: HTTP.Interface {}

extension StripeContracts3.Customers.PaymentMethods.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/customers"
        \.customer
        "payment_methods"
        HTTP.Query.form(StripeContracts3.Customers.PaymentMethods.Request.ListQuery.self)
    }
}

extension StripeContracts3.Customers.PaymentMethods.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/customers"
        \.customer
        "payment_methods"
        \.paymentMethod
        HTTP.Query.form(StripeContracts3.Customers.PaymentMethods.Request.GetQuery.self)
    }
}

extension StripeContracts3.Customers.PaymentMethods {
    public enum Request {}
}

extension StripeContracts3.Customers.PaymentMethods.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var allowRedisplay: StripeContracts3.Customers.PaymentMethods.Request.ListQuery.AllowRedisplay?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?
        public var type: StripeContracts3.Customers.PaymentMethods.Request.ListQuery.TypeValue?

        public init(
            allowRedisplay: StripeContracts3.Customers.PaymentMethods.Request.ListQuery.AllowRedisplay? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil,
            type: StripeContracts3.Customers.PaymentMethods.Request.ListQuery.TypeValue? = nil
        ) {
            self.allowRedisplay = allowRedisplay
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.type = type
        }
    }
}

extension StripeContracts3.Customers.PaymentMethods.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts3.Customers.PaymentMethods {
    public enum Reply {}
}

extension StripeContracts3.Customers.PaymentMethods.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.PaymentMethod]
        public var hasMore: Bool
        public let object: StripeContracts3.Customers.PaymentMethods.Reply.List.Object
        public var url: String

        public init(data: [Stripe.PaymentMethod], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.PaymentMethod], hasMore: Bool, object: StripeContracts3.Customers.PaymentMethods.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts3.Customers.PaymentMethods.Request.ListQuery.AllowRedisplay {
    public var description: String { rawValue }
}

extension StripeContracts3.Customers.PaymentMethods.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts3.Customers.PaymentMethods.Request.ListQuery {
    public enum AllowRedisplay: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case limited
        case unspecified
    }
}

extension StripeContracts3.Customers.PaymentMethods.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case acssDebit = "acss_debit"
        case affirm
        case afterpayClearpay = "afterpay_clearpay"
        case alipay
        case alma
        case amazonPay = "amazon_pay"
        case auBecsDebit = "au_becs_debit"
        case bacsDebit = "bacs_debit"
        case bancontact
        case billie
        case bizum
        case blik
        case boleto
        case card
        case cashapp
        case crypto
        case custom
        case customerBalance = "customer_balance"
        case eps
        case fpx
        case giropay
        case grabpay
        case ideal
        case kakaoPay = "kakao_pay"
        case klarna
        case konbini
        case krCard = "kr_card"
        case link
        case mbWay = "mb_way"
        case mobilepay
        case multibanco
        case naverPay = "naver_pay"
        case nzBankAccount = "nz_bank_account"
        case oxxo
        case p24
        case payByBank = "pay_by_bank"
        case payco
        case paynow
        case paypal
        case paypay
        case payto
        case pix
        case promptpay
        case revolutPay = "revolut_pay"
        case samsungPay = "samsung_pay"
        case satispay
        case scalapay
        case sepaDebit = "sepa_debit"
        case sequra
        case sofort
        case sunbit
        case swish
        case twint
        case upi
        case usBankAccount = "us_bank_account"
        case wechatPay = "wechat_pay"
        case wero
        case zip
    }
}

extension StripeContracts3.Customers.PaymentMethods.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts3.Customers.PaymentMethods.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
