public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountSettings: Hashable, Sendable, JSON.Coded {
        public var branding: Stripe.AccountBrandingSettings
        public var cardPayments: Stripe.AccountCardPaymentsSettings
        public var dashboard: Stripe.AccountDashboardSettings
        public var payments: Stripe.AccountPaymentsSettings
        public var bacsDebitPayments: Stripe.AccountBacsDebitPaymentsSettings?
        public var cardIssuing: Stripe.AccountCardIssuingSettings?
        public var invoices: Stripe.AccountInvoicesSettings?
        public var payouts: Stripe.AccountPayoutSettings?
        public var paypayPayments: Stripe.AccountPaypayPaymentsSettings?
        public var sepaDebitPayments: Stripe.AccountSepaDebitPaymentsSettings?
        public var treasury: Stripe.AccountTreasurySettings?

        @inline(never)
        public init(
            branding: Stripe.AccountBrandingSettings,
            cardPayments: Stripe.AccountCardPaymentsSettings,
            dashboard: Stripe.AccountDashboardSettings,
            payments: Stripe.AccountPaymentsSettings,
            bacsDebitPayments: Stripe.AccountBacsDebitPaymentsSettings? = nil,
            cardIssuing: Stripe.AccountCardIssuingSettings? = nil,
            invoices: Stripe.AccountInvoicesSettings? = nil,
            payouts: Stripe.AccountPayoutSettings? = nil,
            paypayPayments: Stripe.AccountPaypayPaymentsSettings? = nil,
            sepaDebitPayments: Stripe.AccountSepaDebitPaymentsSettings? = nil,
            treasury: Stripe.AccountTreasurySettings? = nil
        ) {
            self.branding = branding
            self.cardPayments = cardPayments
            self.dashboard = dashboard
            self.payments = payments
            self.bacsDebitPayments = bacsDebitPayments
            self.cardIssuing = cardIssuing
            self.invoices = invoices
            self.payouts = payouts
            self.paypayPayments = paypayPayments
            self.sepaDebitPayments = sepaDebitPayments
            self.treasury = treasury
        }
    }
}
