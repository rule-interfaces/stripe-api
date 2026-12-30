public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MandatePaymentMethodDetails: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var acssDebit: Stripe.MandateAcssDebit?
        public var amazonPay: JSON?
        public var auBecsDebit: Stripe.MandateAuBecsDebit?
        public var bacsDebit: Stripe.MandateBacsDebit?
        public var blik: Stripe.MandateBlik?
        public var card: Stripe.CardMandatePaymentMethodDetails?
        public var cashapp: JSON?
        public var kakaoPay: JSON?
        public var klarna: JSON?
        public var krCard: JSON?
        public var link: JSON?
        public var naverPay: JSON?
        public var nzBankAccount: JSON?
        public var paypal: Stripe.MandatePaypal?
        public var payto: Stripe.MandatePayto?
        public var pix: Stripe.MandatePix?
        public var revolutPay: JSON?
        public var sepaDebit: Stripe.MandateSepaDebit?
        public var twint: JSON?
        public var upi: Stripe.MandateUpi?
        public var usBankAccount: Stripe.MandateUsBankAccount?

        @inline(never)
        public init(
            type: String,
            acssDebit: Stripe.MandateAcssDebit? = nil,
            amazonPay: JSON? = nil,
            auBecsDebit: Stripe.MandateAuBecsDebit? = nil,
            bacsDebit: Stripe.MandateBacsDebit? = nil,
            blik: Stripe.MandateBlik? = nil,
            card: Stripe.CardMandatePaymentMethodDetails? = nil,
            cashapp: JSON? = nil,
            kakaoPay: JSON? = nil,
            klarna: JSON? = nil,
            krCard: JSON? = nil,
            link: JSON? = nil,
            naverPay: JSON? = nil,
            nzBankAccount: JSON? = nil,
            paypal: Stripe.MandatePaypal? = nil,
            payto: Stripe.MandatePayto? = nil,
            pix: Stripe.MandatePix? = nil,
            revolutPay: JSON? = nil,
            sepaDebit: Stripe.MandateSepaDebit? = nil,
            twint: JSON? = nil,
            upi: Stripe.MandateUpi? = nil,
            usBankAccount: Stripe.MandateUsBankAccount? = nil
        ) {
            self.type = type
            self.acssDebit = acssDebit
            self.amazonPay = amazonPay
            self.auBecsDebit = auBecsDebit
            self.bacsDebit = bacsDebit
            self.blik = blik
            self.card = card
            self.cashapp = cashapp
            self.kakaoPay = kakaoPay
            self.klarna = klarna
            self.krCard = krCard
            self.link = link
            self.naverPay = naverPay
            self.nzBankAccount = nzBankAccount
            self.paypal = paypal
            self.payto = payto
            self.pix = pix
            self.revolutPay = revolutPay
            self.sepaDebit = sepaDebit
            self.twint = twint
            self.upi = upi
            self.usBankAccount = usBankAccount
        }
    }
}
