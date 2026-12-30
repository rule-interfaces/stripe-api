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
    public struct BalanceSettings: BalanceSettings.Interface, Sendable {
        public protocol Interface {
            func get(_ query: StripeContracts2.BalanceSettings.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.BalanceSettings
            func update(
                _ headers: StripeContracts2.BalanceSettings.Request.UpdateHeaders,
                _ request: StripeContracts2.BalanceSettings.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.BalanceSettings
        }
    }
}

extension StripeContracts2.BalanceSettings: HTTP.Interface {}

extension StripeContracts2.BalanceSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/balance_settings"
        HTTP.Query.form(StripeContracts2.BalanceSettings.Request.GetQuery.self)
    }
}

extension StripeContracts2.BalanceSettings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/balance_settings"
        HTTP.Header.record(StripeContracts2.BalanceSettings.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts2.BalanceSettings.Request.Update.self)
    }
}

extension StripeContracts2.BalanceSettings {
    public enum Request {}
}

extension StripeContracts2.BalanceSettings.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts2.BalanceSettings.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.BalanceSettings.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var payments: StripeContracts2.BalanceSettings.Request.Update.Payments?

        public init(expand: [String]? = nil, payments: StripeContracts2.BalanceSettings.Request.Update.Payments? = nil) {
            self.expand = expand
            self.payments = payments
        }
    }
}

extension StripeContracts2.BalanceSettings.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.BalanceSettings.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.BalanceSettings.Request.Update.Payments.Payouts.AutomaticTransferRulesByCurrency.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts2.BalanceSettings.Request.Update.Payments.Payouts.AutomaticTransferRulesByCurrency {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case transferAll = "transfer_all"
        case transferUpToAmount = "transfer_up_to_amount"
    }
}

extension StripeContracts2.BalanceSettings.Request.Update.Payments.Payouts.Schedule.Interval {
    public var description: String { rawValue }
}

extension StripeContracts2.BalanceSettings.Request.Update.Payments.Payouts.Schedule.WeeklyPayoutDays {
    public var description: String { rawValue }
}

extension StripeContracts2.BalanceSettings.Request.Update.Payments.Payouts.Schedule {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case daily
        case manual
        case monthly
        case weekly
    }
}

extension StripeContracts2.BalanceSettings.Request.Update.Payments.Payouts.Schedule {
    public enum WeeklyPayoutDays: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case friday
        case monday
        case thursday
        case tuesday
        case wednesday
    }
}

extension StripeContracts2.BalanceSettings.Request.Update.Payments.Payouts {
    @Form(keys: .snake)
    public struct AutomaticTransferRulesByCurrency: Hashable, Sendable, Form.Coded {
        public var payoutMethod: String
        public var type: StripeContracts2.BalanceSettings.Request.Update.Payments.Payouts.AutomaticTransferRulesByCurrency.TypeValue
        public var transferUpToAmount: Int64?

        public init(payoutMethod: String, type: StripeContracts2.BalanceSettings.Request.Update.Payments.Payouts.AutomaticTransferRulesByCurrency.TypeValue, transferUpToAmount: Int64? = nil) {
            self.payoutMethod = payoutMethod
            self.type = type
            self.transferUpToAmount = transferUpToAmount
        }
    }
}

extension StripeContracts2.BalanceSettings.Request.Update.Payments.Payouts {
    @Form(keys: .snake)
    public struct Schedule: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts2.BalanceSettings.Request.Update.Payments.Payouts.Schedule.Interval?
        public var monthlyPayoutDays: [Int64]?
        public var weeklyPayoutDays: [StripeContracts2.BalanceSettings.Request.Update.Payments.Payouts.Schedule.WeeklyPayoutDays]?

        public init(
            interval: StripeContracts2.BalanceSettings.Request.Update.Payments.Payouts.Schedule.Interval? = nil,
            monthlyPayoutDays: [Int64]? = nil,
            weeklyPayoutDays: [StripeContracts2.BalanceSettings.Request.Update.Payments.Payouts.Schedule.WeeklyPayoutDays]? = nil
        ) {
            self.interval = interval
            self.monthlyPayoutDays = monthlyPayoutDays
            self.weeklyPayoutDays = weeklyPayoutDays
        }
    }
}

extension StripeContracts2.BalanceSettings.Request.Update.Payments.SettlementCurrencies {
    public var description: String { rawValue }
}

extension StripeContracts2.BalanceSettings.Request.Update.Payments.SettlementTiming {
    @Form(keys: .snake)
    public struct StartOfDay: Hashable, Sendable, Form.Coded {
        public var hour: Int64?
        public var minutes: Int64?
        public var timezone: String?

        public init(hour: Int64? = nil, minutes: Int64? = nil, timezone: String? = nil) {
            self.hour = hour
            self.minutes = minutes
            self.timezone = timezone
        }
    }
}

extension StripeContracts2.BalanceSettings.Request.Update.Payments {
    @Form(keys: .snake)
    public struct Payouts: Hashable, Sendable, Form.Coded {
        public var automaticTransferRulesByCurrency: Stripe.Change<[String: Stripe.Change<[StripeContracts2.BalanceSettings.Request.Update.Payments.Payouts.AutomaticTransferRulesByCurrency]>]>?
        public var minimumBalanceByCurrency: Stripe.Change<[String: Stripe.Change<Int64>]>?
        public var schedule: StripeContracts2.BalanceSettings.Request.Update.Payments.Payouts.Schedule?
        public var statementDescriptor: String?

        public init(
            automaticTransferRulesByCurrency: Stripe.Change<[String: Stripe.Change<[StripeContracts2.BalanceSettings.Request.Update.Payments.Payouts.AutomaticTransferRulesByCurrency]>]>? = nil,
            minimumBalanceByCurrency: Stripe.Change<[String: Stripe.Change<Int64>]>? = nil,
            schedule: StripeContracts2.BalanceSettings.Request.Update.Payments.Payouts.Schedule? = nil,
            statementDescriptor: String? = nil
        ) {
            self.automaticTransferRulesByCurrency = automaticTransferRulesByCurrency
            self.minimumBalanceByCurrency = minimumBalanceByCurrency
            self.schedule = schedule
            self.statementDescriptor = statementDescriptor
        }
    }
}

extension StripeContracts2.BalanceSettings.Request.Update.Payments {
    public enum SettlementCurrencies: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case disabled
        case enabled
    }
}

extension StripeContracts2.BalanceSettings.Request.Update.Payments {
    @Form(keys: .snake)
    public struct SettlementTiming: Hashable, Sendable, Form.Coded {
        public var delayDaysOverride: Stripe.Change<Int64>?
        public var startOfDay: Stripe.Change<StripeContracts2.BalanceSettings.Request.Update.Payments.SettlementTiming.StartOfDay>?

        public init(delayDaysOverride: Stripe.Change<Int64>? = nil, startOfDay: Stripe.Change<StripeContracts2.BalanceSettings.Request.Update.Payments.SettlementTiming.StartOfDay>? = nil) {
            self.delayDaysOverride = delayDaysOverride
            self.startOfDay = startOfDay
        }
    }
}

extension StripeContracts2.BalanceSettings.Request.Update {
    @Form(keys: .snake)
    public struct Payments: Hashable, Sendable, Form.Coded {
        public var debitNegativeBalances: Bool?
        public var payouts: StripeContracts2.BalanceSettings.Request.Update.Payments.Payouts?
        public var settlementCurrencies: [String: StripeContracts2.BalanceSettings.Request.Update.Payments.SettlementCurrencies]?
        public var settlementTiming: StripeContracts2.BalanceSettings.Request.Update.Payments.SettlementTiming?

        public init(
            debitNegativeBalances: Bool? = nil,
            payouts: StripeContracts2.BalanceSettings.Request.Update.Payments.Payouts? = nil,
            settlementCurrencies: [String: StripeContracts2.BalanceSettings.Request.Update.Payments.SettlementCurrencies]? = nil,
            settlementTiming: StripeContracts2.BalanceSettings.Request.Update.Payments.SettlementTiming? = nil
        ) {
            self.debitNegativeBalances = debitNegativeBalances
            self.payouts = payouts
            self.settlementCurrencies = settlementCurrencies
            self.settlementTiming = settlementTiming
        }
    }
}
