public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsightsResourcesPaymentEvaluationMoneyMovementCard: Hashable, Sendable, JSON.Coded {
        public var customerPresence: Stripe.InsightsResourcesPaymentEvaluationMoneyMovementCard.CustomerPresence?
        public var paymentType: Stripe.InsightsResourcesPaymentEvaluationMoneyMovementCard.PaymentType?

        public init(
            customerPresence: Stripe.InsightsResourcesPaymentEvaluationMoneyMovementCard.CustomerPresence? = nil,
            paymentType: Stripe.InsightsResourcesPaymentEvaluationMoneyMovementCard.PaymentType? = nil
        ) {
            self.customerPresence = customerPresence
            self.paymentType = paymentType
        }
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationMoneyMovementCard.CustomerPresence {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off_session": .offSession
            case "on_session": .onSession
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .offSession: "off_session"
        case .onSession: "on_session"
        case .other(let value): value
        }
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationMoneyMovementCard.PaymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "one_off": .oneOff
            case "recurring": .recurring
            case "setup_one_off": .setupOneOff
            case "setup_recurring": .setupRecurring
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oneOff: "one_off"
        case .recurring: "recurring"
        case .setupOneOff: "setup_one_off"
        case .setupRecurring: "setup_recurring"
        case .other(let value): value
        }
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationMoneyMovementCard {
    public enum CustomerPresence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case offSession
        case onSession
        case other(String)
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationMoneyMovementCard {
    public enum PaymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oneOff
        case recurring
        case setupOneOff
        case setupRecurring
        case other(String)
    }
}
