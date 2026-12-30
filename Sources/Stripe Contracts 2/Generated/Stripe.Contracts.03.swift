import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Stripe_Types
public import Stripe_Types_6

extension StripeContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccountSessions: AccountSessions.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: StripeContracts2.AccountSessions.Request.CreateHeaders,
                _ request: StripeContracts2.AccountSessions.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.AccountSession
        }
    }
}

extension StripeContracts2.AccountSessions: HTTP.Interface {}

extension StripeContracts2.AccountSessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/account_sessions"
        HTTP.Header.record(StripeContracts2.AccountSessions.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts2.AccountSessions.Request.Create.self)
    }
}

extension StripeContracts2.AccountSessions {
    public enum Request {}
}

extension StripeContracts2.AccountSessions.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.AccountSessions.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var account: String
        public var components: StripeContracts2.AccountSessions.Request.Create.Components
        public var expand: [String]?

        @inline(never)
        public init(account: String, components: StripeContracts2.AccountSessions.Request.Create.Components, expand: [String]? = nil) {
            self.account = account
            self.components = components
            self.expand = expand
        }
    }
}

extension StripeContracts2.AccountSessions.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.AccountSessions.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components.AccountManagement {
    @Form(keys: .snake)
    public struct Features: Hashable, Sendable, Form.Coded {
        public var disableStripeUserAuthentication: Bool?
        public var externalAccountCollection: Bool?

        public init(disableStripeUserAuthentication: Bool? = nil, externalAccountCollection: Bool? = nil) {
            self.disableStripeUserAuthentication = disableStripeUserAuthentication
            self.externalAccountCollection = externalAccountCollection
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components.AccountOnboarding {
    @Form(keys: .snake)
    public struct Features: Hashable, Sendable, Form.Coded {
        public var disableStripeUserAuthentication: Bool?
        public var externalAccountCollection: Bool?

        public init(disableStripeUserAuthentication: Bool? = nil, externalAccountCollection: Bool? = nil) {
            self.disableStripeUserAuthentication = disableStripeUserAuthentication
            self.externalAccountCollection = externalAccountCollection
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components.Balances {
    @Form(keys: .snake)
    public struct Features: Hashable, Sendable, Form.Coded {
        public var disableStripeUserAuthentication: Bool?
        public var editPayoutSchedule: Bool?
        public var externalAccountCollection: Bool?
        public var instantPayouts: Bool?
        public var standardPayouts: Bool?

        public init(disableStripeUserAuthentication: Bool? = nil, editPayoutSchedule: Bool? = nil, externalAccountCollection: Bool? = nil, instantPayouts: Bool? = nil, standardPayouts: Bool? = nil) {
            self.disableStripeUserAuthentication = disableStripeUserAuthentication
            self.editPayoutSchedule = editPayoutSchedule
            self.externalAccountCollection = externalAccountCollection
            self.instantPayouts = instantPayouts
            self.standardPayouts = standardPayouts
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components.DisputesList {
    @Form(keys: .snake)
    public struct Features: Hashable, Sendable, Form.Coded {
        public var capturePayments: Bool?
        public var destinationOnBehalfOfChargeManagement: Bool?
        public var disputeManagement: Bool?
        public var refundManagement: Bool?
        public var smartDisputesManagement: Bool?

        public init(
            capturePayments: Bool? = nil,
            destinationOnBehalfOfChargeManagement: Bool? = nil,
            disputeManagement: Bool? = nil,
            refundManagement: Bool? = nil,
            smartDisputesManagement: Bool? = nil
        ) {
            self.capturePayments = capturePayments
            self.destinationOnBehalfOfChargeManagement = destinationOnBehalfOfChargeManagement
            self.disputeManagement = disputeManagement
            self.refundManagement = refundManagement
            self.smartDisputesManagement = smartDisputesManagement
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components.FinancialAccount {
    @Form(keys: .snake)
    public struct Features: Hashable, Sendable, Form.Coded {
        public var disableStripeUserAuthentication: Bool?
        public var externalAccountCollection: Bool?
        public var sendMoney: Bool?
        public var transferBalance: Bool?

        public init(disableStripeUserAuthentication: Bool? = nil, externalAccountCollection: Bool? = nil, sendMoney: Bool? = nil, transferBalance: Bool? = nil) {
            self.disableStripeUserAuthentication = disableStripeUserAuthentication
            self.externalAccountCollection = externalAccountCollection
            self.sendMoney = sendMoney
            self.transferBalance = transferBalance
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components.FinancialAccountTransactions {
    @Form(keys: .snake)
    public struct Features: Hashable, Sendable, Form.Coded {
        public var cardSpendDisputeManagement: Bool?

        public init(cardSpendDisputeManagement: Bool? = nil) {
            self.cardSpendDisputeManagement = cardSpendDisputeManagement
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components.InstantPayoutsPromotion {
    @Form(keys: .snake)
    public struct Features: Hashable, Sendable, Form.Coded {
        public var disableStripeUserAuthentication: Bool?
        public var externalAccountCollection: Bool?
        public var instantPayouts: Bool?

        public init(disableStripeUserAuthentication: Bool? = nil, externalAccountCollection: Bool? = nil, instantPayouts: Bool? = nil) {
            self.disableStripeUserAuthentication = disableStripeUserAuthentication
            self.externalAccountCollection = externalAccountCollection
            self.instantPayouts = instantPayouts
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components.IssuingCard {
    @Form(keys: .snake)
    public struct Features: Hashable, Sendable, Form.Coded {
        public var cardManagement: Bool?
        public var cardSpendDisputeManagement: Bool?
        public var cardholderManagement: Bool?
        public var spendControlManagement: Bool?

        public init(cardManagement: Bool? = nil, cardSpendDisputeManagement: Bool? = nil, cardholderManagement: Bool? = nil, spendControlManagement: Bool? = nil) {
            self.cardManagement = cardManagement
            self.cardSpendDisputeManagement = cardSpendDisputeManagement
            self.cardholderManagement = cardholderManagement
            self.spendControlManagement = spendControlManagement
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components.IssuingCardsList {
    @Form(keys: .snake)
    public struct Features: Hashable, Sendable, Form.Coded {
        public var cardManagement: Bool?
        public var cardSpendDisputeManagement: Bool?
        public var cardholderManagement: Bool?
        public var disableStripeUserAuthentication: Bool?
        public var spendControlManagement: Bool?

        public init(
            cardManagement: Bool? = nil,
            cardSpendDisputeManagement: Bool? = nil,
            cardholderManagement: Bool? = nil,
            disableStripeUserAuthentication: Bool? = nil,
            spendControlManagement: Bool? = nil
        ) {
            self.cardManagement = cardManagement
            self.cardSpendDisputeManagement = cardSpendDisputeManagement
            self.cardholderManagement = cardholderManagement
            self.disableStripeUserAuthentication = disableStripeUserAuthentication
            self.spendControlManagement = spendControlManagement
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components.NotificationBanner {
    @Form(keys: .snake)
    public struct Features: Hashable, Sendable, Form.Coded {
        public var disableStripeUserAuthentication: Bool?
        public var externalAccountCollection: Bool?

        public init(disableStripeUserAuthentication: Bool? = nil, externalAccountCollection: Bool? = nil) {
            self.disableStripeUserAuthentication = disableStripeUserAuthentication
            self.externalAccountCollection = externalAccountCollection
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components.PaymentDetails {
    @Form(keys: .snake)
    public struct Features: Hashable, Sendable, Form.Coded {
        public var capturePayments: Bool?
        public var destinationOnBehalfOfChargeManagement: Bool?
        public var disputeManagement: Bool?
        public var refundManagement: Bool?
        public var smartDisputesManagement: Bool?

        public init(
            capturePayments: Bool? = nil,
            destinationOnBehalfOfChargeManagement: Bool? = nil,
            disputeManagement: Bool? = nil,
            refundManagement: Bool? = nil,
            smartDisputesManagement: Bool? = nil
        ) {
            self.capturePayments = capturePayments
            self.destinationOnBehalfOfChargeManagement = destinationOnBehalfOfChargeManagement
            self.disputeManagement = disputeManagement
            self.refundManagement = refundManagement
            self.smartDisputesManagement = smartDisputesManagement
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components.PaymentDisputes {
    @Form(keys: .snake)
    public struct Features: Hashable, Sendable, Form.Coded {
        public var destinationOnBehalfOfChargeManagement: Bool?
        public var disputeManagement: Bool?
        public var refundManagement: Bool?
        public var smartDisputesManagement: Bool?

        public init(destinationOnBehalfOfChargeManagement: Bool? = nil, disputeManagement: Bool? = nil, refundManagement: Bool? = nil, smartDisputesManagement: Bool? = nil) {
            self.destinationOnBehalfOfChargeManagement = destinationOnBehalfOfChargeManagement
            self.disputeManagement = disputeManagement
            self.refundManagement = refundManagement
            self.smartDisputesManagement = smartDisputesManagement
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components.PaymentMethodSettings {
    @Form(keys: .snake)
    public struct Features: Hashable, Sendable, Form.Coded {
        public var disableStripeUserAuthentication: Bool?

        public init(disableStripeUserAuthentication: Bool? = nil) {
            self.disableStripeUserAuthentication = disableStripeUserAuthentication
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components.Payments {
    @Form(keys: .snake)
    public struct Features: Hashable, Sendable, Form.Coded {
        public var capturePayments: Bool?
        public var destinationOnBehalfOfChargeManagement: Bool?
        public var disputeManagement: Bool?
        public var refundManagement: Bool?
        public var smartDisputesManagement: Bool?

        public init(
            capturePayments: Bool? = nil,
            destinationOnBehalfOfChargeManagement: Bool? = nil,
            disputeManagement: Bool? = nil,
            refundManagement: Bool? = nil,
            smartDisputesManagement: Bool? = nil
        ) {
            self.capturePayments = capturePayments
            self.destinationOnBehalfOfChargeManagement = destinationOnBehalfOfChargeManagement
            self.disputeManagement = disputeManagement
            self.refundManagement = refundManagement
            self.smartDisputesManagement = smartDisputesManagement
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components.Payouts {
    @Form(keys: .snake)
    public struct Features: Hashable, Sendable, Form.Coded {
        public var disableStripeUserAuthentication: Bool?
        public var editPayoutSchedule: Bool?
        public var externalAccountCollection: Bool?
        public var instantPayouts: Bool?
        public var standardPayouts: Bool?

        public init(disableStripeUserAuthentication: Bool? = nil, editPayoutSchedule: Bool? = nil, externalAccountCollection: Bool? = nil, instantPayouts: Bool? = nil, standardPayouts: Bool? = nil) {
            self.disableStripeUserAuthentication = disableStripeUserAuthentication
            self.editPayoutSchedule = editPayoutSchedule
            self.externalAccountCollection = externalAccountCollection
            self.instantPayouts = instantPayouts
            self.standardPayouts = standardPayouts
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct AccountManagement: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var features: StripeContracts2.AccountSessions.Request.Create.Components.AccountManagement.Features?

        public init(enabled: Bool, features: StripeContracts2.AccountSessions.Request.Create.Components.AccountManagement.Features? = nil) {
            self.enabled = enabled
            self.features = features
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct AccountOnboarding: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var features: StripeContracts2.AccountSessions.Request.Create.Components.AccountOnboarding.Features?

        public init(enabled: Bool, features: StripeContracts2.AccountSessions.Request.Create.Components.AccountOnboarding.Features? = nil) {
            self.enabled = enabled
            self.features = features
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct BalanceReport: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var features: [String: String]?

        public init(enabled: Bool, features: [String: String]? = nil) {
            self.enabled = enabled
            self.features = features
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct Balances: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var features: StripeContracts2.AccountSessions.Request.Create.Components.Balances.Features?

        public init(enabled: Bool, features: StripeContracts2.AccountSessions.Request.Create.Components.Balances.Features? = nil) {
            self.enabled = enabled
            self.features = features
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct DisputesList: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var features: StripeContracts2.AccountSessions.Request.Create.Components.DisputesList.Features?

        public init(enabled: Bool, features: StripeContracts2.AccountSessions.Request.Create.Components.DisputesList.Features? = nil) {
            self.enabled = enabled
            self.features = features
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct Documents: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var features: [String: String]?

        public init(enabled: Bool, features: [String: String]? = nil) {
            self.enabled = enabled
            self.features = features
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct FinancialAccount: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var features: StripeContracts2.AccountSessions.Request.Create.Components.FinancialAccount.Features?

        public init(enabled: Bool, features: StripeContracts2.AccountSessions.Request.Create.Components.FinancialAccount.Features? = nil) {
            self.enabled = enabled
            self.features = features
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct FinancialAccountTransactions: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var features: StripeContracts2.AccountSessions.Request.Create.Components.FinancialAccountTransactions.Features?

        public init(enabled: Bool, features: StripeContracts2.AccountSessions.Request.Create.Components.FinancialAccountTransactions.Features? = nil) {
            self.enabled = enabled
            self.features = features
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct InstantPayoutsPromotion: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var features: StripeContracts2.AccountSessions.Request.Create.Components.InstantPayoutsPromotion.Features?

        public init(enabled: Bool, features: StripeContracts2.AccountSessions.Request.Create.Components.InstantPayoutsPromotion.Features? = nil) {
            self.enabled = enabled
            self.features = features
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct IssuingCard: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var features: StripeContracts2.AccountSessions.Request.Create.Components.IssuingCard.Features?

        public init(enabled: Bool, features: StripeContracts2.AccountSessions.Request.Create.Components.IssuingCard.Features? = nil) {
            self.enabled = enabled
            self.features = features
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct IssuingCardsList: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var features: StripeContracts2.AccountSessions.Request.Create.Components.IssuingCardsList.Features?

        public init(enabled: Bool, features: StripeContracts2.AccountSessions.Request.Create.Components.IssuingCardsList.Features? = nil) {
            self.enabled = enabled
            self.features = features
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct NotificationBanner: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var features: StripeContracts2.AccountSessions.Request.Create.Components.NotificationBanner.Features?

        public init(enabled: Bool, features: StripeContracts2.AccountSessions.Request.Create.Components.NotificationBanner.Features? = nil) {
            self.enabled = enabled
            self.features = features
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct PaymentDetails: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var features: StripeContracts2.AccountSessions.Request.Create.Components.PaymentDetails.Features?

        public init(enabled: Bool, features: StripeContracts2.AccountSessions.Request.Create.Components.PaymentDetails.Features? = nil) {
            self.enabled = enabled
            self.features = features
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct PaymentDisputes: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var features: StripeContracts2.AccountSessions.Request.Create.Components.PaymentDisputes.Features?

        public init(enabled: Bool, features: StripeContracts2.AccountSessions.Request.Create.Components.PaymentDisputes.Features? = nil) {
            self.enabled = enabled
            self.features = features
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct PaymentMethodSettings: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var features: StripeContracts2.AccountSessions.Request.Create.Components.PaymentMethodSettings.Features?

        public init(enabled: Bool, features: StripeContracts2.AccountSessions.Request.Create.Components.PaymentMethodSettings.Features? = nil) {
            self.enabled = enabled
            self.features = features
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct Payments: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var features: StripeContracts2.AccountSessions.Request.Create.Components.Payments.Features?

        public init(enabled: Bool, features: StripeContracts2.AccountSessions.Request.Create.Components.Payments.Features? = nil) {
            self.enabled = enabled
            self.features = features
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct PayoutDetails: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var features: [String: String]?

        public init(enabled: Bool, features: [String: String]? = nil) {
            self.enabled = enabled
            self.features = features
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct PayoutReconciliationReport: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var features: [String: String]?

        public init(enabled: Bool, features: [String: String]? = nil) {
            self.enabled = enabled
            self.features = features
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct Payouts: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var features: StripeContracts2.AccountSessions.Request.Create.Components.Payouts.Features?

        public init(enabled: Bool, features: StripeContracts2.AccountSessions.Request.Create.Components.Payouts.Features? = nil) {
            self.enabled = enabled
            self.features = features
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct PayoutsList: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var features: [String: String]?

        public init(enabled: Bool, features: [String: String]? = nil) {
            self.enabled = enabled
            self.features = features
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct ReportingChart: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var features: [String: String]?

        public init(enabled: Bool, features: [String: String]? = nil) {
            self.enabled = enabled
            self.features = features
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct TaxRegistrations: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var features: [String: String]?

        public init(enabled: Bool, features: [String: String]? = nil) {
            self.enabled = enabled
            self.features = features
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct TaxSettings: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var features: [String: String]?

        public init(enabled: Bool, features: [String: String]? = nil) {
            self.enabled = enabled
            self.features = features
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct TerminalHardwareOrders: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var features: [String: String]?

        public init(enabled: Bool, features: [String: String]? = nil) {
            self.enabled = enabled
            self.features = features
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create.Components {
    @Form(keys: .snake)
    public struct TerminalHardwareShop: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var features: [String: String]?

        public init(enabled: Bool, features: [String: String]? = nil) {
            self.enabled = enabled
            self.features = features
        }
    }
}

extension StripeContracts2.AccountSessions.Request.Create {
    @Form(keys: .snake)
    public struct Components: Hashable, Sendable, Form.Coded {
        public var accountManagement: StripeContracts2.AccountSessions.Request.Create.Components.AccountManagement?
        public var accountOnboarding: StripeContracts2.AccountSessions.Request.Create.Components.AccountOnboarding?
        public var balanceReport: StripeContracts2.AccountSessions.Request.Create.Components.BalanceReport?
        public var balances: StripeContracts2.AccountSessions.Request.Create.Components.Balances?
        public var disputesList: StripeContracts2.AccountSessions.Request.Create.Components.DisputesList?
        public var documents: StripeContracts2.AccountSessions.Request.Create.Components.Documents?
        public var financialAccount: StripeContracts2.AccountSessions.Request.Create.Components.FinancialAccount?
        public var financialAccountTransactions: StripeContracts2.AccountSessions.Request.Create.Components.FinancialAccountTransactions?
        public var instantPayoutsPromotion: StripeContracts2.AccountSessions.Request.Create.Components.InstantPayoutsPromotion?
        public var issuingCard: StripeContracts2.AccountSessions.Request.Create.Components.IssuingCard?
        public var issuingCardsList: StripeContracts2.AccountSessions.Request.Create.Components.IssuingCardsList?
        public var notificationBanner: StripeContracts2.AccountSessions.Request.Create.Components.NotificationBanner?
        public var paymentDetails: StripeContracts2.AccountSessions.Request.Create.Components.PaymentDetails?
        public var paymentDisputes: StripeContracts2.AccountSessions.Request.Create.Components.PaymentDisputes?
        public var paymentMethodSettings: StripeContracts2.AccountSessions.Request.Create.Components.PaymentMethodSettings?
        public var payments: StripeContracts2.AccountSessions.Request.Create.Components.Payments?
        public var payoutDetails: StripeContracts2.AccountSessions.Request.Create.Components.PayoutDetails?
        public var payoutReconciliationReport: StripeContracts2.AccountSessions.Request.Create.Components.PayoutReconciliationReport?
        public var payouts: StripeContracts2.AccountSessions.Request.Create.Components.Payouts?
        public var payoutsList: StripeContracts2.AccountSessions.Request.Create.Components.PayoutsList?
        public var reportingChart: StripeContracts2.AccountSessions.Request.Create.Components.ReportingChart?
        public var taxRegistrations: StripeContracts2.AccountSessions.Request.Create.Components.TaxRegistrations?
        public var taxSettings: StripeContracts2.AccountSessions.Request.Create.Components.TaxSettings?
        public var terminalHardwareOrders: StripeContracts2.AccountSessions.Request.Create.Components.TerminalHardwareOrders?
        public var terminalHardwareShop: StripeContracts2.AccountSessions.Request.Create.Components.TerminalHardwareShop?

        @inline(never)
        public init(
            accountManagement: StripeContracts2.AccountSessions.Request.Create.Components.AccountManagement? = nil,
            accountOnboarding: StripeContracts2.AccountSessions.Request.Create.Components.AccountOnboarding? = nil,
            balanceReport: StripeContracts2.AccountSessions.Request.Create.Components.BalanceReport? = nil,
            balances: StripeContracts2.AccountSessions.Request.Create.Components.Balances? = nil,
            disputesList: StripeContracts2.AccountSessions.Request.Create.Components.DisputesList? = nil,
            documents: StripeContracts2.AccountSessions.Request.Create.Components.Documents? = nil,
            financialAccount: StripeContracts2.AccountSessions.Request.Create.Components.FinancialAccount? = nil,
            financialAccountTransactions: StripeContracts2.AccountSessions.Request.Create.Components.FinancialAccountTransactions? = nil,
            instantPayoutsPromotion: StripeContracts2.AccountSessions.Request.Create.Components.InstantPayoutsPromotion? = nil,
            issuingCard: StripeContracts2.AccountSessions.Request.Create.Components.IssuingCard? = nil,
            issuingCardsList: StripeContracts2.AccountSessions.Request.Create.Components.IssuingCardsList? = nil,
            notificationBanner: StripeContracts2.AccountSessions.Request.Create.Components.NotificationBanner? = nil,
            paymentDetails: StripeContracts2.AccountSessions.Request.Create.Components.PaymentDetails? = nil,
            paymentDisputes: StripeContracts2.AccountSessions.Request.Create.Components.PaymentDisputes? = nil,
            paymentMethodSettings: StripeContracts2.AccountSessions.Request.Create.Components.PaymentMethodSettings? = nil,
            payments: StripeContracts2.AccountSessions.Request.Create.Components.Payments? = nil,
            payoutDetails: StripeContracts2.AccountSessions.Request.Create.Components.PayoutDetails? = nil,
            payoutReconciliationReport: StripeContracts2.AccountSessions.Request.Create.Components.PayoutReconciliationReport? = nil,
            payouts: StripeContracts2.AccountSessions.Request.Create.Components.Payouts? = nil,
            payoutsList: StripeContracts2.AccountSessions.Request.Create.Components.PayoutsList? = nil,
            reportingChart: StripeContracts2.AccountSessions.Request.Create.Components.ReportingChart? = nil,
            taxRegistrations: StripeContracts2.AccountSessions.Request.Create.Components.TaxRegistrations? = nil,
            taxSettings: StripeContracts2.AccountSessions.Request.Create.Components.TaxSettings? = nil,
            terminalHardwareOrders: StripeContracts2.AccountSessions.Request.Create.Components.TerminalHardwareOrders? = nil,
            terminalHardwareShop: StripeContracts2.AccountSessions.Request.Create.Components.TerminalHardwareShop? = nil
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
