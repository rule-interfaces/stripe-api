public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupAttemptPaymentMethodDetails: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var acssDebit: JSON?
        public var amazonPay: JSON?
        public var auBecsDebit: JSON?
        public var bacsDebit: JSON?
        public var bancontact: Stripe.SetupAttemptPaymentMethodDetailsBancontact?
        public var blik: Stripe.SetupAttemptPaymentMethodDetailsBlik?
        public var boleto: JSON?
        public var card: Stripe.SetupAttemptPaymentMethodDetailsCard?
        public var cardPresent: Stripe.SetupAttemptPaymentMethodDetailsCardPresent?
        public var cashapp: JSON?
        public var ideal: Stripe.SetupAttemptPaymentMethodDetailsIdeal?
        public var kakaoPay: JSON?
        public var klarna: JSON?
        public var krCard: JSON?
        public var link: JSON?
        public var naverPay: Stripe.SetupAttemptPaymentMethodDetailsNaverPay?
        public var nzBankAccount: JSON?
        public var paypal: JSON?
        public var payto: JSON?
        public var pix: Stripe.SetupAttemptPaymentMethodDetailsPix?
        public var revolutPay: JSON?
        public var satispay: JSON?
        public var sepaDebit: JSON?
        public var sofort: Stripe.SetupAttemptPaymentMethodDetailsSofort?
        public var twint: JSON?
        public var upi: JSON?
        public var usBankAccount: JSON?

        @inline(never)
        public init(
            type: String,
            acssDebit: JSON? = nil,
            amazonPay: JSON? = nil,
            auBecsDebit: JSON? = nil,
            bacsDebit: JSON? = nil,
            bancontact: Stripe.SetupAttemptPaymentMethodDetailsBancontact? = nil,
            blik: Stripe.SetupAttemptPaymentMethodDetailsBlik? = nil,
            boleto: JSON? = nil,
            card: Stripe.SetupAttemptPaymentMethodDetailsCard? = nil,
            cardPresent: Stripe.SetupAttemptPaymentMethodDetailsCardPresent? = nil,
            cashapp: JSON? = nil,
            ideal: Stripe.SetupAttemptPaymentMethodDetailsIdeal? = nil,
            kakaoPay: JSON? = nil,
            klarna: JSON? = nil,
            krCard: JSON? = nil,
            link: JSON? = nil,
            naverPay: Stripe.SetupAttemptPaymentMethodDetailsNaverPay? = nil,
            nzBankAccount: JSON? = nil,
            paypal: JSON? = nil,
            payto: JSON? = nil,
            pix: Stripe.SetupAttemptPaymentMethodDetailsPix? = nil,
            revolutPay: JSON? = nil,
            satispay: JSON? = nil,
            sepaDebit: JSON? = nil,
            sofort: Stripe.SetupAttemptPaymentMethodDetailsSofort? = nil,
            twint: JSON? = nil,
            upi: JSON? = nil,
            usBankAccount: JSON? = nil
        ) {
            self.type = type
            self.acssDebit = acssDebit
            self.amazonPay = amazonPay
            self.auBecsDebit = auBecsDebit
            self.bacsDebit = bacsDebit
            self.bancontact = bancontact
            self.blik = blik
            self.boleto = boleto
            self.card = card
            self.cardPresent = cardPresent
            self.cashapp = cashapp
            self.ideal = ideal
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
            self.satispay = satispay
            self.sepaDebit = sepaDebit
            self.sofort = sofort
            self.twint = twint
            self.upi = upi
            self.usBankAccount = usBankAccount
        }
    }
}
