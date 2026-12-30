public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_5
public import Stripe_Types_6
public import Stripe_Types_7

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentLink: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var afterCompletion: Stripe.PaymentLinksResourceAfterCompletion
        public var allowPromotionCodes: Bool
        public var automaticTax: Stripe.PaymentLinksResourceAutomaticTax
        public var billingAddressCollection: Stripe.PaymentLink.BillingAddressCollection
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var customFields: [Stripe.PaymentLinksResourceCustomFields]
        public var customText: Stripe.PaymentLinksResourceCustomText
        public var customerCreation: Stripe.PaymentLink.CustomerCreation
        public var id: String
        public var livemode: Bool
        public var metadata: [String: String]
        public let object: Stripe.PaymentLink.Object
        public var paymentMethodCollection: Stripe.PaymentLink.PaymentMethodCollection
        public var phoneNumberCollection: Stripe.PaymentLinksResourcePhoneNumberCollection
        public var shippingOptions: [Stripe.PaymentLinksResourceShippingOption]
        public var submitType: Stripe.PaymentLink.SubmitType
        public var taxIdCollection: Stripe.PaymentLinksResourceTaxIdCollection
        public var url: String
        public var application: Stripe.PaymentLink.Application?
        public var applicationFeeAmount: Int64?
        public var applicationFeePercent: Double?
        public var consentCollection: Stripe.PaymentLinksResourceConsentCollection?
        public var inactiveMessage: String?
        public var invoiceCreation: Stripe.PaymentLinksResourceInvoiceCreation?
        public var lineItems: Stripe.PaymentLink.LineItems?
        public var managedPayments: Stripe.SmorResourceManagedPayments?
        public var nameCollection: Stripe.PaymentLinksResourceNameCollection?
        public var onBehalfOf: Stripe.Expandable<Stripe.Account>?
        public var optionalItems: [Stripe.PaymentLinksResourceOptionalItem]?
        public var paymentIntentData: Stripe.PaymentLinksResourcePaymentIntentData?
        public var paymentMethodOptions: Stripe.PaymentLinksResourcePaymentMethodOptions?
        public var paymentMethodTypes: [Stripe.PaymentLink.PaymentMethodTypes]?
        public var restrictions: Stripe.PaymentLinksResourceRestrictions?
        public var shippingAddressCollection: Stripe.PaymentLinksResourceShippingAddressCollection?
        public var subscriptionData: Stripe.PaymentLinksResourceSubscriptionData?
        public var transferData: Stripe.PaymentLinksResourceTransferData?

        @inline(never)
        public init(
            active: Bool,
            afterCompletion: Stripe.PaymentLinksResourceAfterCompletion,
            allowPromotionCodes: Bool,
            automaticTax: Stripe.PaymentLinksResourceAutomaticTax,
            billingAddressCollection: Stripe.PaymentLink.BillingAddressCollection,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            customFields: [Stripe.PaymentLinksResourceCustomFields],
            customText: Stripe.PaymentLinksResourceCustomText,
            customerCreation: Stripe.PaymentLink.CustomerCreation,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            paymentMethodCollection: Stripe.PaymentLink.PaymentMethodCollection,
            phoneNumberCollection: Stripe.PaymentLinksResourcePhoneNumberCollection,
            shippingOptions: [Stripe.PaymentLinksResourceShippingOption],
            submitType: Stripe.PaymentLink.SubmitType,
            taxIdCollection: Stripe.PaymentLinksResourceTaxIdCollection,
            url: String,
            application: Stripe.PaymentLink.Application? = nil,
            applicationFeeAmount: Int64? = nil,
            applicationFeePercent: Double? = nil,
            consentCollection: Stripe.PaymentLinksResourceConsentCollection? = nil,
            inactiveMessage: String? = nil,
            invoiceCreation: Stripe.PaymentLinksResourceInvoiceCreation? = nil,
            lineItems: Stripe.PaymentLink.LineItems? = nil,
            managedPayments: Stripe.SmorResourceManagedPayments? = nil,
            nameCollection: Stripe.PaymentLinksResourceNameCollection? = nil,
            onBehalfOf: Stripe.Expandable<Stripe.Account>? = nil,
            optionalItems: [Stripe.PaymentLinksResourceOptionalItem]? = nil,
            paymentIntentData: Stripe.PaymentLinksResourcePaymentIntentData? = nil,
            paymentMethodOptions: Stripe.PaymentLinksResourcePaymentMethodOptions? = nil,
            paymentMethodTypes: [Stripe.PaymentLink.PaymentMethodTypes]? = nil,
            restrictions: Stripe.PaymentLinksResourceRestrictions? = nil,
            shippingAddressCollection: Stripe.PaymentLinksResourceShippingAddressCollection? = nil,
            subscriptionData: Stripe.PaymentLinksResourceSubscriptionData? = nil,
            transferData: Stripe.PaymentLinksResourceTransferData? = nil
        ) {
            self.active = active
            self.afterCompletion = afterCompletion
            self.allowPromotionCodes = allowPromotionCodes
            self.automaticTax = automaticTax
            self.billingAddressCollection = billingAddressCollection
            self.currency = currency
            self.customFields = customFields
            self.customText = customText
            self.customerCreation = customerCreation
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.paymentMethodCollection = paymentMethodCollection
            self.phoneNumberCollection = phoneNumberCollection
            self.shippingOptions = shippingOptions
            self.submitType = submitType
            self.taxIdCollection = taxIdCollection
            self.url = url
            self.application = application
            self.applicationFeeAmount = applicationFeeAmount
            self.applicationFeePercent = applicationFeePercent
            self.consentCollection = consentCollection
            self.inactiveMessage = inactiveMessage
            self.invoiceCreation = invoiceCreation
            self.lineItems = lineItems
            self.managedPayments = managedPayments
            self.nameCollection = nameCollection
            self.onBehalfOf = onBehalfOf
            self.optionalItems = optionalItems
            self.paymentIntentData = paymentIntentData
            self.paymentMethodOptions = paymentMethodOptions
            self.paymentMethodTypes = paymentMethodTypes
            self.restrictions = restrictions
            self.shippingAddressCollection = shippingAddressCollection
            self.subscriptionData = subscriptionData
            self.transferData = transferData
            self.object = .paymentLink
        }

        private init(
            active: Bool,
            afterCompletion: Stripe.PaymentLinksResourceAfterCompletion,
            allowPromotionCodes: Bool,
            automaticTax: Stripe.PaymentLinksResourceAutomaticTax,
            billingAddressCollection: Stripe.PaymentLink.BillingAddressCollection,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            customFields: [Stripe.PaymentLinksResourceCustomFields],
            customText: Stripe.PaymentLinksResourceCustomText,
            customerCreation: Stripe.PaymentLink.CustomerCreation,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            object: Stripe.PaymentLink.Object,
            paymentMethodCollection: Stripe.PaymentLink.PaymentMethodCollection,
            phoneNumberCollection: Stripe.PaymentLinksResourcePhoneNumberCollection,
            shippingOptions: [Stripe.PaymentLinksResourceShippingOption],
            submitType: Stripe.PaymentLink.SubmitType,
            taxIdCollection: Stripe.PaymentLinksResourceTaxIdCollection,
            url: String,
            application: Stripe.PaymentLink.Application?,
            applicationFeeAmount: Int64?,
            applicationFeePercent: Double?,
            consentCollection: Stripe.PaymentLinksResourceConsentCollection?,
            inactiveMessage: String?,
            invoiceCreation: Stripe.PaymentLinksResourceInvoiceCreation?,
            lineItems: Stripe.PaymentLink.LineItems?,
            managedPayments: Stripe.SmorResourceManagedPayments?,
            nameCollection: Stripe.PaymentLinksResourceNameCollection?,
            onBehalfOf: Stripe.Expandable<Stripe.Account>?,
            optionalItems: [Stripe.PaymentLinksResourceOptionalItem]?,
            paymentIntentData: Stripe.PaymentLinksResourcePaymentIntentData?,
            paymentMethodOptions: Stripe.PaymentLinksResourcePaymentMethodOptions?,
            paymentMethodTypes: [Stripe.PaymentLink.PaymentMethodTypes]?,
            restrictions: Stripe.PaymentLinksResourceRestrictions?,
            shippingAddressCollection: Stripe.PaymentLinksResourceShippingAddressCollection?,
            subscriptionData: Stripe.PaymentLinksResourceSubscriptionData?,
            transferData: Stripe.PaymentLinksResourceTransferData?
        ) {
            self.active = active
            self.afterCompletion = afterCompletion
            self.allowPromotionCodes = allowPromotionCodes
            self.automaticTax = automaticTax
            self.billingAddressCollection = billingAddressCollection
            self.currency = currency
            self.customFields = customFields
            self.customText = customText
            self.customerCreation = customerCreation
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.object = object
            self.paymentMethodCollection = paymentMethodCollection
            self.phoneNumberCollection = phoneNumberCollection
            self.shippingOptions = shippingOptions
            self.submitType = submitType
            self.taxIdCollection = taxIdCollection
            self.url = url
            self.application = application
            self.applicationFeeAmount = applicationFeeAmount
            self.applicationFeePercent = applicationFeePercent
            self.consentCollection = consentCollection
            self.inactiveMessage = inactiveMessage
            self.invoiceCreation = invoiceCreation
            self.lineItems = lineItems
            self.managedPayments = managedPayments
            self.nameCollection = nameCollection
            self.onBehalfOf = onBehalfOf
            self.optionalItems = optionalItems
            self.paymentIntentData = paymentIntentData
            self.paymentMethodOptions = paymentMethodOptions
            self.paymentMethodTypes = paymentMethodTypes
            self.restrictions = restrictions
            self.shippingAddressCollection = shippingAddressCollection
            self.subscriptionData = subscriptionData
            self.transferData = transferData
        }
    }
}

extension Stripe.PaymentLink.Application {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("application") { return .deletedApplication(try Stripe.DeletedApplication.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("application") { return .application(try Stripe.Application.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .application(let value): try Stripe.Application.coder.json(value)
                case .deletedApplication(let value): try Stripe.DeletedApplication.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentLink.BillingAddressCollection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "required": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .required: "required"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentLink.CustomerCreation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "always": .always
            case "if_required": .ifRequired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .always: "always"
        case .ifRequired: "if_required"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentLink.LineItems.Object {
    public var description: String { rawValue }
}

extension Stripe.PaymentLink.LineItems {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension Stripe.PaymentLink.Object {
    public var description: String { rawValue }
}

extension Stripe.PaymentLink.PaymentMethodCollection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "always": .always
            case "if_required": .ifRequired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .always: "always"
        case .ifRequired: "if_required"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentLink.PaymentMethodTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "affirm": .affirm
            case "afterpay_clearpay": .afterpayClearpay
            case "alipay": .alipay
            case "alma": .alma
            case "au_becs_debit": .auBecsDebit
            case "bacs_debit": .bacsDebit
            case "bancontact": .bancontact
            case "billie": .billie
            case "bizum": .bizum
            case "blik": .blik
            case "boleto": .boleto
            case "card": .card
            case "cashapp": .cashapp
            case "eps": .eps
            case "fpx": .fpx
            case "giropay": .giropay
            case "grabpay": .grabpay
            case "ideal": .ideal
            case "klarna": .klarna
            case "konbini": .konbini
            case "link": .link
            case "mb_way": .mbWay
            case "mobilepay": .mobilepay
            case "multibanco": .multibanco
            case "oxxo": .oxxo
            case "p24": .p24
            case "pay_by_bank": .payByBank
            case "paynow": .paynow
            case "paypal": .paypal
            case "paypay": .paypay
            case "payto": .payto
            case "pix": .pix
            case "promptpay": .promptpay
            case "satispay": .satispay
            case "scalapay": .scalapay
            case "sepa_debit": .sepaDebit
            case "sequra": .sequra
            case "sofort": .sofort
            case "sunbit": .sunbit
            case "swish": .swish
            case "twint": .twint
            case "upi": .upi
            case "us_bank_account": .usBankAccount
            case "wechat_pay": .wechatPay
            case "wero": .wero
            case "zip": .zip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .affirm: "affirm"
        case .afterpayClearpay: "afterpay_clearpay"
        case .alipay: "alipay"
        case .alma: "alma"
        case .auBecsDebit: "au_becs_debit"
        case .bacsDebit: "bacs_debit"
        case .bancontact: "bancontact"
        case .billie: "billie"
        case .bizum: "bizum"
        case .blik: "blik"
        case .boleto: "boleto"
        case .card: "card"
        case .cashapp: "cashapp"
        case .eps: "eps"
        case .fpx: "fpx"
        case .giropay: "giropay"
        case .grabpay: "grabpay"
        case .ideal: "ideal"
        case .klarna: "klarna"
        case .konbini: "konbini"
        case .link: "link"
        case .mbWay: "mb_way"
        case .mobilepay: "mobilepay"
        case .multibanco: "multibanco"
        case .oxxo: "oxxo"
        case .p24: "p24"
        case .payByBank: "pay_by_bank"
        case .paynow: "paynow"
        case .paypal: "paypal"
        case .paypay: "paypay"
        case .payto: "payto"
        case .pix: "pix"
        case .promptpay: "promptpay"
        case .satispay: "satispay"
        case .scalapay: "scalapay"
        case .sepaDebit: "sepa_debit"
        case .sequra: "sequra"
        case .sofort: "sofort"
        case .sunbit: "sunbit"
        case .swish: "swish"
        case .twint: "twint"
        case .upi: "upi"
        case .usBankAccount: "us_bank_account"
        case .wechatPay: "wechat_pay"
        case .wero: "wero"
        case .zip: "zip"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentLink.SubmitType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "book": .book
            case "donate": .donate
            case "pay": .pay
            case "subscribe": .subscribe
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .book: "book"
        case .donate: "donate"
        case .pay: "pay"
        case .subscribe: "subscribe"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentLink {
    public enum Application: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case application(Stripe.Application)
        indirect case deletedApplication(Stripe.DeletedApplication)
        case other(JSON)
    }
}

extension Stripe.PaymentLink {
    public enum BillingAddressCollection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case required
        case other(String)
    }
}

extension Stripe.PaymentLink {
    public enum CustomerCreation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case ifRequired
        case other(String)
    }
}

extension Stripe.PaymentLink {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItems: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.Item]
        public var hasMore: Bool
        public let object: Stripe.PaymentLink.LineItems.Object
        public var url: String

        public init(data: [Stripe.Item], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.Item], hasMore: Bool, object: Stripe.PaymentLink.LineItems.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension Stripe.PaymentLink {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paymentLink = "payment_link"
    }
}

extension Stripe.PaymentLink {
    public enum PaymentMethodCollection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case ifRequired
        case other(String)
    }
}

extension Stripe.PaymentLink {
    public enum PaymentMethodTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case affirm
        case afterpayClearpay
        case alipay
        case alma
        case auBecsDebit
        case bacsDebit
        case bancontact
        case billie
        case bizum
        case blik
        case boleto
        case card
        case cashapp
        case eps
        case fpx
        case giropay
        case grabpay
        case ideal
        case klarna
        case konbini
        case link
        case mbWay
        case mobilepay
        case multibanco
        case oxxo
        case p24
        case payByBank
        case paynow
        case paypal
        case paypay
        case payto
        case pix
        case promptpay
        case satispay
        case scalapay
        case sepaDebit
        case sequra
        case sofort
        case sunbit
        case swish
        case twint
        case upi
        case usBankAccount
        case wechatPay
        case wero
        case zip
        case other(String)
    }
}

extension Stripe.PaymentLink {
    public enum SubmitType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case book
        case donate
        case pay
        case subscribe
        case other(String)
    }
}
