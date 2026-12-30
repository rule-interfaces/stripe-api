public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryOutboundTransfersResourceUsDomesticWireTrackingDetails: Hashable, Sendable, JSON.Coded {
        public var chips: String?
        public var imad: String?
        public var omad: String?

        public init(chips: String? = nil, imad: String? = nil, omad: String? = nil) {
            self.chips = chips
            self.imad = imad
            self.omad = omad
        }
    }
}
