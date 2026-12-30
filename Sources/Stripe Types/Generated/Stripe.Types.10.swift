public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4
public import Stripe_Types_5
public import Stripe_Types_7

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarPaymentEvaluation: Hashable, Sendable, JSON.Coded {
        public var createdAt: Int64
        public var events: [Stripe.InsightsResourcesPaymentEvaluationEvent]
        public var id: String
        public var livemode: Bool
        public let object: Stripe.RadarPaymentEvaluation.Object
        public var recommendedAction: Stripe.RadarPaymentEvaluation.RecommendedAction
        public var signals: Stripe.InsightsResourcesPaymentEvaluationSignals
        public var additionalDetails: Stripe.InsightsResourcesPaymentEvaluationAdditionalDetails?
        public var clientDeviceMetadataDetails: Stripe.InsightsResourcesPaymentEvaluationClientDeviceMetadata?
        public var customerDetails: Stripe.InsightsResourcesPaymentEvaluationCustomerDetails?
        public var metadata: [String: String]?
        public var outcome: Stripe.InsightsResourcesPaymentEvaluationOutcome?
        public var paymentDetails: Stripe.InsightsResourcesPaymentEvaluationPaymentDetails?

        @inline(never)
        public init(
            createdAt: Int64,
            events: [Stripe.InsightsResourcesPaymentEvaluationEvent],
            id: String,
            livemode: Bool,
            recommendedAction: Stripe.RadarPaymentEvaluation.RecommendedAction,
            signals: Stripe.InsightsResourcesPaymentEvaluationSignals,
            additionalDetails: Stripe.InsightsResourcesPaymentEvaluationAdditionalDetails? = nil,
            clientDeviceMetadataDetails: Stripe.InsightsResourcesPaymentEvaluationClientDeviceMetadata? = nil,
            customerDetails: Stripe.InsightsResourcesPaymentEvaluationCustomerDetails? = nil,
            metadata: [String: String]? = nil,
            outcome: Stripe.InsightsResourcesPaymentEvaluationOutcome? = nil,
            paymentDetails: Stripe.InsightsResourcesPaymentEvaluationPaymentDetails? = nil
        ) {
            self.createdAt = createdAt
            self.events = events
            self.id = id
            self.livemode = livemode
            self.recommendedAction = recommendedAction
            self.signals = signals
            self.additionalDetails = additionalDetails
            self.clientDeviceMetadataDetails = clientDeviceMetadataDetails
            self.customerDetails = customerDetails
            self.metadata = metadata
            self.outcome = outcome
            self.paymentDetails = paymentDetails
            self.object = .radarPaymentEvaluation
        }

        private init(
            createdAt: Int64,
            events: [Stripe.InsightsResourcesPaymentEvaluationEvent],
            id: String,
            livemode: Bool,
            object: Stripe.RadarPaymentEvaluation.Object,
            recommendedAction: Stripe.RadarPaymentEvaluation.RecommendedAction,
            signals: Stripe.InsightsResourcesPaymentEvaluationSignals,
            additionalDetails: Stripe.InsightsResourcesPaymentEvaluationAdditionalDetails?,
            clientDeviceMetadataDetails: Stripe.InsightsResourcesPaymentEvaluationClientDeviceMetadata?,
            customerDetails: Stripe.InsightsResourcesPaymentEvaluationCustomerDetails?,
            metadata: [String: String]?,
            outcome: Stripe.InsightsResourcesPaymentEvaluationOutcome?,
            paymentDetails: Stripe.InsightsResourcesPaymentEvaluationPaymentDetails?
        ) {
            self.createdAt = createdAt
            self.events = events
            self.id = id
            self.livemode = livemode
            self.object = object
            self.recommendedAction = recommendedAction
            self.signals = signals
            self.additionalDetails = additionalDetails
            self.clientDeviceMetadataDetails = clientDeviceMetadataDetails
            self.customerDetails = customerDetails
            self.metadata = metadata
            self.outcome = outcome
            self.paymentDetails = paymentDetails
        }
    }
}

extension Stripe.RadarPaymentEvaluation.Object {
    public var description: String { rawValue }
}

extension Stripe.RadarPaymentEvaluation.RecommendedAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "continue": .`continue`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .`continue`: "continue"
        case .other(let value): value
        }
    }
}

extension Stripe.RadarPaymentEvaluation {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case radarPaymentEvaluation = "radar.payment_evaluation"
    }
}

extension Stripe.RadarPaymentEvaluation {
    public enum RecommendedAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case `continue`
        case other(String)
    }
}
