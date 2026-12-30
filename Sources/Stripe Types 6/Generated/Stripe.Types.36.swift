public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionsResourcePaymentSettings: Hashable, Sendable, JSON.Coded {
        public var paymentMethodOptions: Stripe.SubscriptionsResourcePaymentMethodOptions?
        public var paymentMethodTypes: [Stripe.SubscriptionsResourcePaymentSettings.PaymentMethodTypes]?
        public var saveDefaultPaymentMethod: Stripe.SubscriptionsResourcePaymentSettings.SaveDefaultPaymentMethod?

        @inline(never)
        public init(
            paymentMethodOptions: Stripe.SubscriptionsResourcePaymentMethodOptions? = nil,
            paymentMethodTypes: [Stripe.SubscriptionsResourcePaymentSettings.PaymentMethodTypes]? = nil,
            saveDefaultPaymentMethod: Stripe.SubscriptionsResourcePaymentSettings.SaveDefaultPaymentMethod? = nil
        ) {
            self.paymentMethodOptions = paymentMethodOptions
            self.paymentMethodTypes = paymentMethodTypes
            self.saveDefaultPaymentMethod = saveDefaultPaymentMethod
        }
    }
}

extension Stripe.SubscriptionsResourcePaymentSettings.PaymentMethodTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ach_credit_transfer": .achCreditTransfer
            case "ach_debit": .achDebit
            case "acss_debit": .acssDebit
            case "affirm": .affirm
            case "alipay": .alipay
            case "amazon_pay": .amazonPay
            case "au_becs_debit": .auBecsDebit
            case "bacs_debit": .bacsDebit
            case "bancontact": .bancontact
            case "billie": .billie
            case "blik": .blik
            case "boleto": .boleto
            case "card": .card
            case "cashapp": .cashapp
            case "crypto": .crypto
            case "custom": .custom
            case "customer_balance": .customerBalance
            case "eps": .eps
            case "fpx": .fpx
            case "giropay": .giropay
            case "grabpay": .grabpay
            case "ideal": .ideal
            case "jp_credit_transfer": .jpCreditTransfer
            case "kakao_pay": .kakaoPay
            case "klarna": .klarna
            case "konbini": .konbini
            case "kr_card": .krCard
            case "link": .link
            case "mb_way": .mbWay
            case "multibanco": .multibanco
            case "naver_pay": .naverPay
            case "nz_bank_account": .nzBankAccount
            case "p24": .p24
            case "pay_by_bank": .payByBank
            case "payco": .payco
            case "paynow": .paynow
            case "paypal": .paypal
            case "payto": .payto
            case "pix": .pix
            case "promptpay": .promptpay
            case "revolut_pay": .revolutPay
            case "satispay": .satispay
            case "sepa_credit_transfer": .sepaCreditTransfer
            case "sepa_debit": .sepaDebit
            case "sequra": .sequra
            case "sofort": .sofort
            case "swish": .swish
            case "twint": .twint
            case "upi": .upi
            case "us_bank_account": .usBankAccount
            case "wechat_pay": .wechatPay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .achCreditTransfer: "ach_credit_transfer"
        case .achDebit: "ach_debit"
        case .acssDebit: "acss_debit"
        case .affirm: "affirm"
        case .alipay: "alipay"
        case .amazonPay: "amazon_pay"
        case .auBecsDebit: "au_becs_debit"
        case .bacsDebit: "bacs_debit"
        case .bancontact: "bancontact"
        case .billie: "billie"
        case .blik: "blik"
        case .boleto: "boleto"
        case .card: "card"
        case .cashapp: "cashapp"
        case .crypto: "crypto"
        case .custom: "custom"
        case .customerBalance: "customer_balance"
        case .eps: "eps"
        case .fpx: "fpx"
        case .giropay: "giropay"
        case .grabpay: "grabpay"
        case .ideal: "ideal"
        case .jpCreditTransfer: "jp_credit_transfer"
        case .kakaoPay: "kakao_pay"
        case .klarna: "klarna"
        case .konbini: "konbini"
        case .krCard: "kr_card"
        case .link: "link"
        case .mbWay: "mb_way"
        case .multibanco: "multibanco"
        case .naverPay: "naver_pay"
        case .nzBankAccount: "nz_bank_account"
        case .p24: "p24"
        case .payByBank: "pay_by_bank"
        case .payco: "payco"
        case .paynow: "paynow"
        case .paypal: "paypal"
        case .payto: "payto"
        case .pix: "pix"
        case .promptpay: "promptpay"
        case .revolutPay: "revolut_pay"
        case .satispay: "satispay"
        case .sepaCreditTransfer: "sepa_credit_transfer"
        case .sepaDebit: "sepa_debit"
        case .sequra: "sequra"
        case .sofort: "sofort"
        case .swish: "swish"
        case .twint: "twint"
        case .upi: "upi"
        case .usBankAccount: "us_bank_account"
        case .wechatPay: "wechat_pay"
        case .other(let value): value
        }
    }
}

extension Stripe.SubscriptionsResourcePaymentSettings.SaveDefaultPaymentMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "on_subscription": .onSubscription
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .onSubscription: "on_subscription"
        case .other(let value): value
        }
    }
}

extension Stripe.SubscriptionsResourcePaymentSettings {
    public enum PaymentMethodTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case achCreditTransfer
        case achDebit
        case acssDebit
        case affirm
        case alipay
        case amazonPay
        case auBecsDebit
        case bacsDebit
        case bancontact
        case billie
        case blik
        case boleto
        case card
        case cashapp
        case crypto
        case custom
        case customerBalance
        case eps
        case fpx
        case giropay
        case grabpay
        case ideal
        case jpCreditTransfer
        case kakaoPay
        case klarna
        case konbini
        case krCard
        case link
        case mbWay
        case multibanco
        case naverPay
        case nzBankAccount
        case p24
        case payByBank
        case payco
        case paynow
        case paypal
        case payto
        case pix
        case promptpay
        case revolutPay
        case satispay
        case sepaCreditTransfer
        case sepaDebit
        case sequra
        case sofort
        case swish
        case twint
        case upi
        case usBankAccount
        case wechatPay
        case other(String)
    }
}

extension Stripe.SubscriptionsResourcePaymentSettings {
    public enum SaveDefaultPaymentMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case onSubscription
        case other(String)
    }
}
