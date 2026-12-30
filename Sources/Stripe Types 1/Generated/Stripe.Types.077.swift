public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingPersonalizationDesignPreferences: Hashable, Sendable, JSON.Coded {
        public var isDefault: Bool
        public var isPlatformDefault: Bool?

        public init(isDefault: Bool, isPlatformDefault: Bool? = nil) {
            self.isDefault = isDefault
            self.isPlatformDefault = isPlatformDefault
        }
    }
}
