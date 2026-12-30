public import HTTP
public import HTTP_Router_Interface
public import Interface
public import Stripe_Contracts_1
public import Stripe_Contracts_10
public import Stripe_Contracts_11
public import Stripe_Contracts_2
public import Stripe_Contracts_3
public import Stripe_Contracts_4
public import Stripe_Contracts_5
public import Stripe_Contracts_6
public import Stripe_Contracts_7
public import Stripe_Contracts_8
public import Stripe_Contracts_9

extension StripeContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var account: StripeContracts2.Account { get }
            var accountLinks: StripeContracts2.AccountLinks { get }
            var accountSessions: StripeContracts2.AccountSessions { get }
            var accounts: StripeContracts2.Accounts { get }
            var applePay: StripeContracts2.ApplePay { get }
            var applicationFees: StripeContracts2.ApplicationFees { get }
            var apps: StripeContracts2.Apps { get }
            var balance: StripeContracts2.Balance { get }
            var balanceSettings: StripeContracts2.BalanceSettings { get }
            var balanceTransactions: StripeContracts2.BalanceTransactions { get }
            var billing: StripeContracts2.Billing { get }
            var billingPortal: StripeContracts3.BillingPortal { get }
            var charges: StripeContracts3.Charges { get }
            var checkout: StripeContracts3.Checkout { get }
            var climate: StripeContracts3.Climate { get }
            var confirmationTokens: StripeContracts3.ConfirmationTokens { get }
            var countrySpecs: StripeContracts3.CountrySpecs { get }
            var coupons: StripeContracts3.Coupons { get }
            var creditNotes: StripeContracts3.CreditNotes { get }
            var customerSessions: StripeContracts3.CustomerSessions { get }
            var customers: StripeContracts3.Customers { get }
            var disputes: StripeContracts4.Disputes { get }
            var entitlements: StripeContracts4.Entitlements { get }
            var ephemeralKeys: StripeContracts4.EphemeralKeys { get }
            var events: StripeContracts4.Events { get }
            var exchangeRates: StripeContracts4.ExchangeRates { get }
            var externalAccounts: StripeContracts4.ExternalAccounts { get }
            var fileLinks: StripeContracts4.FileLinks { get }
            var files: StripeContracts4.Files { get }
            var financialConnections: StripeContracts4.FinancialConnections { get }
            var forwarding: StripeContracts4.Forwarding { get }
            var identity: StripeContracts4.Identity { get }
            var invoicePayments: StripeContracts4.InvoicePayments { get }
            var invoiceRenderingTemplates: StripeContracts4.InvoiceRenderingTemplates { get }
            var invoiceitems: StripeContracts4.Invoiceitems { get }
            var invoices: StripeContracts4.Invoices { get }
            var issuing: StripeContracts5.Issuing { get }
            var linkAccountSessions: StripeContracts5.LinkAccountSessions { get }
            var linkedAccounts: StripeContracts5.LinkedAccounts { get }
            var mandates: StripeContracts5.Mandates { get }
            var paymentAttemptRecords: StripeContracts5.PaymentAttemptRecords { get }
            var paymentIntents: StripeContracts5.PaymentIntents { get }
            var paymentLinks: StripeContracts6.PaymentLinks { get }
            var paymentMethodConfigurations: StripeContracts6.PaymentMethodConfigurations { get }
            var paymentMethodDomains: StripeContracts6.PaymentMethodDomains { get }
            var paymentMethods: StripeContracts6.PaymentMethods { get }
            var paymentRecords: StripeContracts6.PaymentRecords { get }
            var payouts: StripeContracts6.Payouts { get }
            var plans: StripeContracts6.Plans { get }
            var prices: StripeContracts6.Prices { get }
            var productCatalog: StripeContracts6.ProductCatalog { get }
            var products: StripeContracts6.Products { get }
            var promotionCodes: StripeContracts6.PromotionCodes { get }
            var quotes: StripeContracts6.Quotes { get }
            var radar: StripeContracts6.Radar { get }
            var refunds: StripeContracts7.Refunds { get }
            var reporting: StripeContracts7.Reporting { get }
            var reviews: StripeContracts7.Reviews { get }
            var setupAttempts: StripeContracts7.SetupAttempts { get }
            var setupIntents: StripeContracts7.SetupIntents { get }
            var shippingRates: StripeContracts7.ShippingRates { get }
            var sigma: StripeContracts7.Sigma { get }
            var sources: StripeContracts7.Sources { get }
            var subscriptionItems: StripeContracts7.SubscriptionItems { get }
            var subscriptionSchedules: StripeContracts7.SubscriptionSchedules { get }
            var subscriptions: StripeContracts7.Subscriptions { get }
            var tax: StripeContracts8.Tax { get }
            var taxCodes: StripeContracts8.TaxCodes { get }
            var taxIds: StripeContracts8.TaxIds { get }
            var taxRates: StripeContracts8.TaxRates { get }
            var terminal: StripeContracts8.Terminal { get }
            var testHelpers: StripeContracts9.TestHelpers { get }
            var threeDSecure: StripeContracts9.ThreeDSecure { get }
            var tokens: StripeContracts9.Tokens { get }
            var topups: StripeContracts9.Topups { get }
            var transfers: StripeContracts9.Transfers { get }
            var treasury: StripeContracts9.Treasury { get }
            var webhookEndpoints: StripeContracts10.WebhookEndpoints { get }
            var v2: StripeContracts11.V2 { get }
        }
    }
}

extension StripeContracts.API: HTTP.Interface {}

extension StripeContracts.API {
    public typealias Account = StripeContracts2.Account
}

extension StripeContracts.API {
    public typealias AccountLinks = StripeContracts2.AccountLinks
}

extension StripeContracts.API {
    public typealias AccountSessions = StripeContracts2.AccountSessions
}

extension StripeContracts.API {
    public typealias Accounts = StripeContracts2.Accounts
}

extension StripeContracts.API {
    public typealias ApplePay = StripeContracts2.ApplePay
}

extension StripeContracts.API {
    public typealias ApplicationFees = StripeContracts2.ApplicationFees
}

extension StripeContracts.API {
    public typealias Apps = StripeContracts2.Apps
}

extension StripeContracts.API {
    public typealias Balance = StripeContracts2.Balance
}

extension StripeContracts.API {
    public typealias BalanceSettings = StripeContracts2.BalanceSettings
}

extension StripeContracts.API {
    public typealias BalanceTransactions = StripeContracts2.BalanceTransactions
}

extension StripeContracts.API {
    public typealias Billing = StripeContracts2.Billing
}

extension StripeContracts.API {
    public typealias BillingPortal = StripeContracts3.BillingPortal
}

extension StripeContracts.API {
    public typealias Charges = StripeContracts3.Charges
}

extension StripeContracts.API {
    public typealias Checkout = StripeContracts3.Checkout
}

extension StripeContracts.API {
    public typealias Climate = StripeContracts3.Climate
}

extension StripeContracts.API {
    public typealias ConfirmationTokens = StripeContracts3.ConfirmationTokens
}

extension StripeContracts.API {
    public typealias CountrySpecs = StripeContracts3.CountrySpecs
}

extension StripeContracts.API {
    public typealias Coupons = StripeContracts3.Coupons
}

extension StripeContracts.API {
    public typealias CreditNotes = StripeContracts3.CreditNotes
}

extension StripeContracts.API {
    public typealias CustomerSessions = StripeContracts3.CustomerSessions
}

extension StripeContracts.API {
    public typealias Customers = StripeContracts3.Customers
}

extension StripeContracts.API {
    public typealias Disputes = StripeContracts4.Disputes
}

extension StripeContracts.API {
    public typealias Entitlements = StripeContracts4.Entitlements
}

extension StripeContracts.API {
    public typealias EphemeralKeys = StripeContracts4.EphemeralKeys
}

extension StripeContracts.API {
    public typealias Events = StripeContracts4.Events
}

extension StripeContracts.API {
    public typealias ExchangeRates = StripeContracts4.ExchangeRates
}

extension StripeContracts.API {
    public typealias ExternalAccounts = StripeContracts4.ExternalAccounts
}

extension StripeContracts.API {
    public typealias FileLinks = StripeContracts4.FileLinks
}

extension StripeContracts.API {
    public typealias Files = StripeContracts4.Files
}

extension StripeContracts.API {
    public typealias FinancialConnections = StripeContracts4.FinancialConnections
}

extension StripeContracts.API {
    public typealias Forwarding = StripeContracts4.Forwarding
}

extension StripeContracts.API {
    public typealias Identity = StripeContracts4.Identity
}

extension StripeContracts.API {
    public typealias InvoicePayments = StripeContracts4.InvoicePayments
}

extension StripeContracts.API {
    public typealias InvoiceRenderingTemplates = StripeContracts4.InvoiceRenderingTemplates
}

extension StripeContracts.API {
    public typealias Invoiceitems = StripeContracts4.Invoiceitems
}

extension StripeContracts.API {
    public typealias Invoices = StripeContracts4.Invoices
}

extension StripeContracts.API {
    public typealias Issuing = StripeContracts5.Issuing
}

extension StripeContracts.API {
    public typealias LinkAccountSessions = StripeContracts5.LinkAccountSessions
}

extension StripeContracts.API {
    public typealias LinkedAccounts = StripeContracts5.LinkedAccounts
}

extension StripeContracts.API {
    public typealias Mandates = StripeContracts5.Mandates
}

extension StripeContracts.API {
    public typealias PaymentAttemptRecords = StripeContracts5.PaymentAttemptRecords
}

extension StripeContracts.API {
    public typealias PaymentIntents = StripeContracts5.PaymentIntents
}

extension StripeContracts.API {
    public typealias PaymentLinks = StripeContracts6.PaymentLinks
}

extension StripeContracts.API {
    public typealias PaymentMethodConfigurations = StripeContracts6.PaymentMethodConfigurations
}

extension StripeContracts.API {
    public typealias PaymentMethodDomains = StripeContracts6.PaymentMethodDomains
}

extension StripeContracts.API {
    public typealias PaymentMethods = StripeContracts6.PaymentMethods
}

extension StripeContracts.API {
    public typealias PaymentRecords = StripeContracts6.PaymentRecords
}

extension StripeContracts.API {
    public typealias Payouts = StripeContracts6.Payouts
}

extension StripeContracts.API {
    public typealias Plans = StripeContracts6.Plans
}

extension StripeContracts.API {
    public typealias Prices = StripeContracts6.Prices
}

extension StripeContracts.API {
    public typealias ProductCatalog = StripeContracts6.ProductCatalog
}

extension StripeContracts.API {
    public typealias Products = StripeContracts6.Products
}

extension StripeContracts.API {
    public typealias PromotionCodes = StripeContracts6.PromotionCodes
}

extension StripeContracts.API {
    public typealias Quotes = StripeContracts6.Quotes
}

extension StripeContracts.API {
    public typealias Radar = StripeContracts6.Radar
}

extension StripeContracts.API {
    public typealias Refunds = StripeContracts7.Refunds
}

extension StripeContracts.API {
    public typealias Reporting = StripeContracts7.Reporting
}

extension StripeContracts.API {
    public typealias Reviews = StripeContracts7.Reviews
}

extension StripeContracts.API {
    public typealias SetupAttempts = StripeContracts7.SetupAttempts
}

extension StripeContracts.API {
    public typealias SetupIntents = StripeContracts7.SetupIntents
}

extension StripeContracts.API {
    public typealias ShippingRates = StripeContracts7.ShippingRates
}

extension StripeContracts.API {
    public typealias Sigma = StripeContracts7.Sigma
}

extension StripeContracts.API {
    public typealias Sources = StripeContracts7.Sources
}

extension StripeContracts.API {
    public typealias SubscriptionItems = StripeContracts7.SubscriptionItems
}

extension StripeContracts.API {
    public typealias SubscriptionSchedules = StripeContracts7.SubscriptionSchedules
}

extension StripeContracts.API {
    public typealias Subscriptions = StripeContracts7.Subscriptions
}

extension StripeContracts.API {
    public typealias Tax = StripeContracts8.Tax
}

extension StripeContracts.API {
    public typealias TaxCodes = StripeContracts8.TaxCodes
}

extension StripeContracts.API {
    public typealias TaxIds = StripeContracts8.TaxIds
}

extension StripeContracts.API {
    public typealias TaxRates = StripeContracts8.TaxRates
}

extension StripeContracts.API {
    public typealias Terminal = StripeContracts8.Terminal
}

extension StripeContracts.API {
    public typealias TestHelpers = StripeContracts9.TestHelpers
}

extension StripeContracts.API {
    public typealias ThreeDSecure = StripeContracts9.ThreeDSecure
}

extension StripeContracts.API {
    public typealias Tokens = StripeContracts9.Tokens
}

extension StripeContracts.API {
    public typealias Topups = StripeContracts9.Topups
}

extension StripeContracts.API {
    public typealias Transfers = StripeContracts9.Transfers
}

extension StripeContracts.API {
    public typealias Treasury = StripeContracts9.Treasury
}

extension StripeContracts.API {
    public typealias WebhookEndpoints = StripeContracts10.WebhookEndpoints
}

extension StripeContracts.API {
    public typealias V2 = StripeContracts11.V2
}
