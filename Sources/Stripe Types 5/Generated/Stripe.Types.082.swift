public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentLinksResourceAfterCompletion: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.PaymentLinksResourceAfterCompletion.TypeValue
        public var hostedConfirmation: Stripe.PaymentLinksResourceCompletionBehaviorConfirmationPage?
        public var redirect: Stripe.PaymentLinksResourceCompletionBehaviorRedirect?

        public init(
            type: Stripe.PaymentLinksResourceAfterCompletion.TypeValue,
            hostedConfirmation: Stripe.PaymentLinksResourceCompletionBehaviorConfirmationPage? = nil,
            redirect: Stripe.PaymentLinksResourceCompletionBehaviorRedirect? = nil
        ) {
            self.type = type
            self.hostedConfirmation = hostedConfirmation
            self.redirect = redirect
        }
    }
}

extension Stripe.PaymentLinksResourceAfterCompletion.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hosted_confirmation": .hostedConfirmation
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hostedConfirmation: "hosted_confirmation"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentLinksResourceAfterCompletion {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hostedConfirmation
        case redirect
        case other(String)
    }
}
