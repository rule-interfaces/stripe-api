public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentLinksResourcePaymentIntentData: Hashable, Sendable, JSON.Coded {
        public var metadata: [String: String]
        public var captureMethod: Stripe.PaymentLinksResourcePaymentIntentData.CaptureMethod?
        public var description: String?
        public var setupFutureUsage: Stripe.PaymentLinksResourcePaymentIntentData.SetupFutureUsage?
        public var statementDescriptor: String?
        public var statementDescriptorSuffix: String?
        public var transferGroup: String?

        public init(
            metadata: [String: String],
            captureMethod: Stripe.PaymentLinksResourcePaymentIntentData.CaptureMethod? = nil,
            description: String? = nil,
            setupFutureUsage: Stripe.PaymentLinksResourcePaymentIntentData.SetupFutureUsage? = nil,
            statementDescriptor: String? = nil,
            statementDescriptorSuffix: String? = nil,
            transferGroup: String? = nil
        ) {
            self.metadata = metadata
            self.captureMethod = captureMethod
            self.description = description
            self.setupFutureUsage = setupFutureUsage
            self.statementDescriptor = statementDescriptor
            self.statementDescriptorSuffix = statementDescriptorSuffix
            self.transferGroup = transferGroup
        }
    }
}

extension Stripe.PaymentLinksResourcePaymentIntentData.CaptureMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatic": .automatic
            case "automatic_async": .automaticAsync
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "automatic"
        case .automaticAsync: "automatic_async"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentLinksResourcePaymentIntentData.SetupFutureUsage {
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

extension Stripe.PaymentLinksResourcePaymentIntentData {
    public enum CaptureMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case automaticAsync
        case manual
        case other(String)
    }
}

extension Stripe.PaymentLinksResourcePaymentIntentData {
    public enum SetupFutureUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case offSession
        case onSession
        case other(String)
    }
}
