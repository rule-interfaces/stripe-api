public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupIntentTypeSpecificPaymentMethodOptionsClient: Hashable, Sendable, JSON.Coded {
        public var mandateOptions: Stripe.SetupIntentPaymentMethodOptionsMandateOptionsPayto?
        public var verificationMethod: Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.VerificationMethod?

        public init(
            mandateOptions: Stripe.SetupIntentPaymentMethodOptionsMandateOptionsPayto? = nil,
            verificationMethod: Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.VerificationMethod? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.verificationMethod = verificationMethod
        }
    }
}

extension Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.VerificationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatic": .automatic
            case "instant": .instant
            case "microdeposits": .microdeposits
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "automatic"
        case .instant: "instant"
        case .microdeposits: "microdeposits"
        case .other(let value): value
        }
    }
}

extension Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient {
    public enum VerificationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case instant
        case microdeposits
        case other(String)
    }
}
