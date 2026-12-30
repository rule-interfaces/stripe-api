public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountBrandingSettings: Hashable, Sendable, JSON.Coded {
        public var icon: Stripe.Expandable<Stripe.File>?
        public var logo: Stripe.Expandable<Stripe.File>?
        public var primaryColor: String?
        public var secondaryColor: String?

        public init(icon: Stripe.Expandable<Stripe.File>? = nil, logo: Stripe.Expandable<Stripe.File>? = nil, primaryColor: String? = nil, secondaryColor: String? = nil) {
            self.icon = icon
            self.logo = logo
            self.primaryColor = primaryColor
            self.secondaryColor = secondaryColor
        }
    }
}
