public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionsResourcePaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var acssDebit: Stripe.InvoicePaymentMethodOptionsAcssDebit?
        public var bancontact: Stripe.InvoicePaymentMethodOptionsBancontact?
        public var billie: Stripe.SubscriptionPaymentMethodOptionsBillie?
        public var blik: Stripe.SubscriptionPaymentMethodOptionsBlik?
        public var card: Stripe.SubscriptionPaymentMethodOptionsCard?
        public var customerBalance: Stripe.InvoicePaymentMethodOptionsCustomerBalance?
        public var konbini: JSON?
        public var payto: Stripe.InvoicePaymentMethodOptionsPayto?
        public var pix: Stripe.SubscriptionPaymentMethodOptionsPix?
        public var sepaDebit: JSON?
        public var upi: Stripe.SubscriptionPaymentMethodOptionsUpi?
        public var usBankAccount: Stripe.InvoicePaymentMethodOptionsUsBankAccount?

        @inline(never)
        public init(
            acssDebit: Stripe.InvoicePaymentMethodOptionsAcssDebit? = nil,
            bancontact: Stripe.InvoicePaymentMethodOptionsBancontact? = nil,
            billie: Stripe.SubscriptionPaymentMethodOptionsBillie? = nil,
            blik: Stripe.SubscriptionPaymentMethodOptionsBlik? = nil,
            card: Stripe.SubscriptionPaymentMethodOptionsCard? = nil,
            customerBalance: Stripe.InvoicePaymentMethodOptionsCustomerBalance? = nil,
            konbini: JSON? = nil,
            payto: Stripe.InvoicePaymentMethodOptionsPayto? = nil,
            pix: Stripe.SubscriptionPaymentMethodOptionsPix? = nil,
            sepaDebit: JSON? = nil,
            upi: Stripe.SubscriptionPaymentMethodOptionsUpi? = nil,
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
