public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5
public import Stripe_Types_6
public import Stripe_Types_7

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalReaderReaderResourceReaderAction: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.TerminalReaderReaderResourceReaderAction.Status
        public var type: Stripe.TerminalReaderReaderResourceReaderAction.TypeValue
        public var apiError: Stripe.ApiErrors?
        public var collectInputs: Stripe.TerminalReaderReaderResourceCollectInputsAction?
        public var collectPaymentMethod: Stripe.TerminalReaderReaderResourceCollectPaymentMethodAction?
        public var confirmPaymentIntent: Stripe.TerminalReaderReaderResourceConfirmPaymentIntentAction?
        public var failureCode: String?
        public var failureMessage: String?
        public var printContent: Stripe.TerminalReaderReaderResourcePrintContent?
        public var processPaymentIntent: Stripe.TerminalReaderReaderResourceProcessPaymentIntentAction?
        public var processSetupIntent: Stripe.TerminalReaderReaderResourceProcessSetupIntentAction?
        public var refundPayment: Stripe.TerminalReaderReaderResourceRefundPaymentAction?
        public var setReaderDisplay: Stripe.TerminalReaderReaderResourceSetReaderDisplayAction?

        @inline(never)
        public init(
            status: Stripe.TerminalReaderReaderResourceReaderAction.Status,
            type: Stripe.TerminalReaderReaderResourceReaderAction.TypeValue,
            apiError: Stripe.ApiErrors? = nil,
            collectInputs: Stripe.TerminalReaderReaderResourceCollectInputsAction? = nil,
            collectPaymentMethod: Stripe.TerminalReaderReaderResourceCollectPaymentMethodAction? = nil,
            confirmPaymentIntent: Stripe.TerminalReaderReaderResourceConfirmPaymentIntentAction? = nil,
            failureCode: String? = nil,
            failureMessage: String? = nil,
            printContent: Stripe.TerminalReaderReaderResourcePrintContent? = nil,
            processPaymentIntent: Stripe.TerminalReaderReaderResourceProcessPaymentIntentAction? = nil,
            processSetupIntent: Stripe.TerminalReaderReaderResourceProcessSetupIntentAction? = nil,
            refundPayment: Stripe.TerminalReaderReaderResourceRefundPaymentAction? = nil,
            setReaderDisplay: Stripe.TerminalReaderReaderResourceSetReaderDisplayAction? = nil
        ) {
            self.status = status
            self.type = type
            self.apiError = apiError
            self.collectInputs = collectInputs
            self.collectPaymentMethod = collectPaymentMethod
            self.confirmPaymentIntent = confirmPaymentIntent
            self.failureCode = failureCode
            self.failureMessage = failureMessage
            self.printContent = printContent
            self.processPaymentIntent = processPaymentIntent
            self.processSetupIntent = processSetupIntent
            self.refundPayment = refundPayment
            self.setReaderDisplay = setReaderDisplay
        }
    }
}

extension Stripe.TerminalReaderReaderResourceReaderAction.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failed": .failed
            case "in_progress": .inProgress
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failed: "failed"
        case .inProgress: "in_progress"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension Stripe.TerminalReaderReaderResourceReaderAction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "collect_inputs": .collectInputs
            case "collect_payment_method": .collectPaymentMethod
            case "confirm_payment_intent": .confirmPaymentIntent
            case "print_content": .printContent
            case "process_payment_intent": .processPaymentIntent
            case "process_setup_intent": .processSetupIntent
            case "refund_payment": .refundPayment
            case "set_reader_display": .setReaderDisplay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .collectInputs: "collect_inputs"
        case .collectPaymentMethod: "collect_payment_method"
        case .confirmPaymentIntent: "confirm_payment_intent"
        case .printContent: "print_content"
        case .processPaymentIntent: "process_payment_intent"
        case .processSetupIntent: "process_setup_intent"
        case .refundPayment: "refund_payment"
        case .setReaderDisplay: "set_reader_display"
        case .other(let value): value
        }
    }
}

extension Stripe.TerminalReaderReaderResourceReaderAction {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case inProgress
        case succeeded
        case other(String)
    }
}

extension Stripe.TerminalReaderReaderResourceReaderAction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case collectInputs
        case collectPaymentMethod
        case confirmPaymentIntent
        case printContent
        case processPaymentIntent
        case processSetupIntent
        case refundPayment
        case setReaderDisplay
        case other(String)
    }
}
