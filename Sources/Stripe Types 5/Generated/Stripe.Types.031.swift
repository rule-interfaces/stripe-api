public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectEmbeddedAccountSessionCreateComponents: Hashable, Sendable, JSON.Coded {
        public var accountManagement: Stripe.ConnectEmbeddedAccountConfigClaim
        public var accountOnboarding: Stripe.ConnectEmbeddedAccountConfigClaim
        public var balanceReport: Stripe.ConnectEmbeddedBaseConfigClaim
        public var balances: Stripe.ConnectEmbeddedPayoutsConfig
        public var disputesList: Stripe.ConnectEmbeddedDisputesListConfig
        public var documents: Stripe.ConnectEmbeddedBaseConfigClaim
        public var financialAccount: Stripe.ConnectEmbeddedFinancialAccountConfigClaim
        public var financialAccountTransactions: Stripe.ConnectEmbeddedFinancialAccountTransactionsConfigClaim
        public var instantPayoutsPromotion: Stripe.ConnectEmbeddedInstantPayoutsPromotionConfig
        public var issuingCard: Stripe.ConnectEmbeddedIssuingCardConfigClaim
        public var issuingCardsList: Stripe.ConnectEmbeddedIssuingCardsListConfigClaim
        public var notificationBanner: Stripe.ConnectEmbeddedNotificationBannerConfig
        public var paymentDetails: Stripe.ConnectEmbeddedPaymentsConfigClaim
        public var paymentDisputes: Stripe.ConnectEmbeddedPaymentDisputesConfig
        public var paymentMethodSettings: Stripe.ConnectEmbeddedPaymentMethodSettingsConfigClaim
        public var payments: Stripe.ConnectEmbeddedPaymentsConfigClaim
        public var payoutDetails: Stripe.ConnectEmbeddedBaseConfigClaim
        public var payoutReconciliationReport: Stripe.ConnectEmbeddedBaseConfigClaim
        public var payouts: Stripe.ConnectEmbeddedPayoutsConfig
        public var payoutsList: Stripe.ConnectEmbeddedBaseConfigClaim
        public var reportingChart: Stripe.ConnectEmbeddedBaseConfig
        public var taxRegistrations: Stripe.ConnectEmbeddedBaseConfigClaim
        public var taxSettings: Stripe.ConnectEmbeddedBaseConfigClaim
        public var terminalHardwareOrders: Stripe.ConnectEmbeddedBaseConfig
        public var terminalHardwareShop: Stripe.ConnectEmbeddedBaseConfig

        @inline(never)
        public init(
            accountManagement: Stripe.ConnectEmbeddedAccountConfigClaim,
            accountOnboarding: Stripe.ConnectEmbeddedAccountConfigClaim,
            balanceReport: Stripe.ConnectEmbeddedBaseConfigClaim,
            balances: Stripe.ConnectEmbeddedPayoutsConfig,
            disputesList: Stripe.ConnectEmbeddedDisputesListConfig,
            documents: Stripe.ConnectEmbeddedBaseConfigClaim,
            financialAccount: Stripe.ConnectEmbeddedFinancialAccountConfigClaim,
            financialAccountTransactions: Stripe.ConnectEmbeddedFinancialAccountTransactionsConfigClaim,
            instantPayoutsPromotion: Stripe.ConnectEmbeddedInstantPayoutsPromotionConfig,
            issuingCard: Stripe.ConnectEmbeddedIssuingCardConfigClaim,
            issuingCardsList: Stripe.ConnectEmbeddedIssuingCardsListConfigClaim,
            notificationBanner: Stripe.ConnectEmbeddedNotificationBannerConfig,
            paymentDetails: Stripe.ConnectEmbeddedPaymentsConfigClaim,
            paymentDisputes: Stripe.ConnectEmbeddedPaymentDisputesConfig,
            paymentMethodSettings: Stripe.ConnectEmbeddedPaymentMethodSettingsConfigClaim,
            payments: Stripe.ConnectEmbeddedPaymentsConfigClaim,
            payoutDetails: Stripe.ConnectEmbeddedBaseConfigClaim,
            payoutReconciliationReport: Stripe.ConnectEmbeddedBaseConfigClaim,
            payouts: Stripe.ConnectEmbeddedPayoutsConfig,
            payoutsList: Stripe.ConnectEmbeddedBaseConfigClaim,
            reportingChart: Stripe.ConnectEmbeddedBaseConfig,
            taxRegistrations: Stripe.ConnectEmbeddedBaseConfigClaim,
            taxSettings: Stripe.ConnectEmbeddedBaseConfigClaim,
            terminalHardwareOrders: Stripe.ConnectEmbeddedBaseConfig,
            terminalHardwareShop: Stripe.ConnectEmbeddedBaseConfig
        ) {
            self.accountManagement = accountManagement
            self.accountOnboarding = accountOnboarding
            self.balanceReport = balanceReport
            self.balances = balances
            self.disputesList = disputesList
            self.documents = documents
            self.financialAccount = financialAccount
            self.financialAccountTransactions = financialAccountTransactions
            self.instantPayoutsPromotion = instantPayoutsPromotion
            self.issuingCard = issuingCard
            self.issuingCardsList = issuingCardsList
            self.notificationBanner = notificationBanner
            self.paymentDetails = paymentDetails
            self.paymentDisputes = paymentDisputes
            self.paymentMethodSettings = paymentMethodSettings
            self.payments = payments
            self.payoutDetails = payoutDetails
            self.payoutReconciliationReport = payoutReconciliationReport
            self.payouts = payouts
            self.payoutsList = payoutsList
            self.reportingChart = reportingChart
            self.taxRegistrations = taxRegistrations
            self.taxSettings = taxSettings
            self.terminalHardwareOrders = terminalHardwareOrders
            self.terminalHardwareShop = terminalHardwareShop
        }
    }
}
