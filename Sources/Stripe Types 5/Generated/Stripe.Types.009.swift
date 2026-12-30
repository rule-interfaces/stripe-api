public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDomain: Hashable, Sendable, JSON.Coded {
        public var amazonPay: Stripe.PaymentMethodDomainResourcePaymentMethodStatus
        public var applePay: Stripe.PaymentMethodDomainResourcePaymentMethodStatus
        public var created: Int64
        public var domainName: String
        public var enabled: Bool
        public var googlePay: Stripe.PaymentMethodDomainResourcePaymentMethodStatus
        public var id: String
        public var link: Stripe.PaymentMethodDomainResourcePaymentMethodStatus
        public var livemode: Bool
        public let object: Stripe.PaymentMethodDomain.Object
        public var paypal: Stripe.PaymentMethodDomainResourcePaymentMethodStatus
        public var klarna: Stripe.PaymentMethodDomainResourcePaymentMethodStatus?

        public init(
            amazonPay: Stripe.PaymentMethodDomainResourcePaymentMethodStatus,
            applePay: Stripe.PaymentMethodDomainResourcePaymentMethodStatus,
            created: Int64,
            domainName: String,
            enabled: Bool,
            googlePay: Stripe.PaymentMethodDomainResourcePaymentMethodStatus,
            id: String,
            link: Stripe.PaymentMethodDomainResourcePaymentMethodStatus,
            livemode: Bool,
            paypal: Stripe.PaymentMethodDomainResourcePaymentMethodStatus,
            klarna: Stripe.PaymentMethodDomainResourcePaymentMethodStatus? = nil
        ) {
            self.amazonPay = amazonPay
            self.applePay = applePay
            self.created = created
            self.domainName = domainName
            self.enabled = enabled
            self.googlePay = googlePay
            self.id = id
            self.link = link
            self.livemode = livemode
            self.paypal = paypal
            self.klarna = klarna
            self.object = .paymentMethodDomain
        }

        private init(
            amazonPay: Stripe.PaymentMethodDomainResourcePaymentMethodStatus,
            applePay: Stripe.PaymentMethodDomainResourcePaymentMethodStatus,
            created: Int64,
            domainName: String,
            enabled: Bool,
            googlePay: Stripe.PaymentMethodDomainResourcePaymentMethodStatus,
            id: String,
            link: Stripe.PaymentMethodDomainResourcePaymentMethodStatus,
            livemode: Bool,
            object: Stripe.PaymentMethodDomain.Object,
            paypal: Stripe.PaymentMethodDomainResourcePaymentMethodStatus,
            klarna: Stripe.PaymentMethodDomainResourcePaymentMethodStatus?
        ) {
            self.amazonPay = amazonPay
            self.applePay = applePay
            self.created = created
            self.domainName = domainName
            self.enabled = enabled
            self.googlePay = googlePay
            self.id = id
            self.link = link
            self.livemode = livemode
            self.object = object
            self.paypal = paypal
            self.klarna = klarna
        }
    }
}

extension Stripe.PaymentMethodDomain.Object {
    public var description: String { rawValue }
}

extension Stripe.PaymentMethodDomain {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paymentMethodDomain = "payment_method_domain"
    }
}
