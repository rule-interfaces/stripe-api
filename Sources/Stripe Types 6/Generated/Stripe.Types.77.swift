public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsCardWallet: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.PaymentMethodDetailsCardWallet.TypeValue
        public var amexExpressCheckout: JSON?
        public var applePay: JSON?
        public var dynamicLast4: String?
        public var googlePay: JSON?
        public var link: Stripe.PaymentMethodDetailsCardWalletLink?
        public var masterpass: Stripe.PaymentMethodDetailsCardWalletMasterpass?
        public var samsungPay: JSON?
        public var visaCheckout: Stripe.PaymentMethodDetailsCardWalletVisaCheckout?

        @inline(never)
        public init(
            type: Stripe.PaymentMethodDetailsCardWallet.TypeValue,
            amexExpressCheckout: JSON? = nil,
            applePay: JSON? = nil,
            dynamicLast4: String? = nil,
            googlePay: JSON? = nil,
            link: Stripe.PaymentMethodDetailsCardWalletLink? = nil,
            masterpass: Stripe.PaymentMethodDetailsCardWalletMasterpass? = nil,
            samsungPay: JSON? = nil,
            visaCheckout: Stripe.PaymentMethodDetailsCardWalletVisaCheckout? = nil
        ) {
            self.type = type
            self.amexExpressCheckout = amexExpressCheckout
            self.applePay = applePay
            self.dynamicLast4 = dynamicLast4
            self.googlePay = googlePay
            self.link = link
            self.masterpass = masterpass
            self.samsungPay = samsungPay
            self.visaCheckout = visaCheckout
        }
    }
}

extension Stripe.PaymentMethodDetailsCardWallet.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "amex_express_checkout": .amexExpressCheckout
            case "apple_pay": .applePay
            case "google_pay": .googlePay
            case "link": .link
            case "masterpass": .masterpass
            case "samsung_pay": .samsungPay
            case "visa_checkout": .visaCheckout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amexExpressCheckout: "amex_express_checkout"
        case .applePay: "apple_pay"
        case .googlePay: "google_pay"
        case .link: "link"
        case .masterpass: "masterpass"
        case .samsungPay: "samsung_pay"
        case .visaCheckout: "visa_checkout"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodDetailsCardWallet {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amexExpressCheckout
        case applePay
        case googlePay
        case link
        case masterpass
        case samsungPay
        case visaCheckout
        case other(String)
    }
}
