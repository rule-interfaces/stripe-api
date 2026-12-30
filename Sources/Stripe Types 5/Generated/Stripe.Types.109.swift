public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalConfigurationConfigurationResourceDeviceTypeSpecificConfig: Hashable, Sendable, JSON.Coded {
        public var splashscreen: Stripe.Expandable<Stripe.File>?

        public init(splashscreen: Stripe.Expandable<Stripe.File>? = nil) {
            self.splashscreen = splashscreen
        }
    }
}
