public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicesPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var acssDebit: Stripe.InvoicePaymentMethodOptionsAcssDebit?
        public var bancontact: Stripe.InvoicePaymentMethodOptionsBancontact?
        public var billie: Stripe.InvoicePaymentMethodOptionsBillie?
        public var blik: JSON?
        public var card: Stripe.InvoicePaymentMethodOptionsCard?
        public var customerBalance: Stripe.InvoicePaymentMethodOptionsCustomerBalance?
        public var konbini: JSON?
        public var payto: Stripe.InvoicePaymentMethodOptionsPayto?
        public var pix: Stripe.InvoicePaymentMethodOptionsPix?
        public var sepaDebit: JSON?
        public var upi: Stripe.InvoicePaymentMethodOptionsUpi?
        public var usBankAccount: Stripe.InvoicePaymentMethodOptionsUsBankAccount?

        public init(
            acssDebit: Stripe.InvoicePaymentMethodOptionsAcssDebit? = nil,
            bancontact: Stripe.InvoicePaymentMethodOptionsBancontact? = nil,
            billie: Stripe.InvoicePaymentMethodOptionsBillie? = nil,
            blik: JSON? = nil,
            card: Stripe.InvoicePaymentMethodOptionsCard? = nil,
            customerBalance: Stripe.InvoicePaymentMethodOptionsCustomerBalance? = nil,
            konbini: JSON? = nil,
            payto: Stripe.InvoicePaymentMethodOptionsPayto? = nil,
            pix: Stripe.InvoicePaymentMethodOptionsPix? = nil,
            sepaDebit: JSON? = nil,
            upi: Stripe.InvoicePaymentMethodOptionsUpi? = nil,
            usBankAccount: Stripe.InvoicePaymentMethodOptionsUsBankAccount? = nil
        ) {
            self.acssDebit = acssDebit
            self.bancontact = bancontact
            self.billie = billie
            self.blik = blik
            self.card = card
            self.customerBalance = customerBalance
            self.konbini = konbini
            self.payto = payto
            self.pix = pix
            self.sepaDebit = sepaDebit
            self.upi = upi
            self.usBankAccount = usBankAccount
        }
    }
}
