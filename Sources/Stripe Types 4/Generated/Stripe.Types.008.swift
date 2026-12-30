public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Coupon: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var duration: Stripe.Coupon.Duration
        public var id: String
        public var livemode: Bool
        public let object: Stripe.Coupon.Object
        public var timesRedeemed: Int64
        public var valid: Bool
        public var amountOff: Int64?
        public var appliesTo: Stripe.CouponAppliesTo?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var currencyOptions: [String: Stripe.CouponCurrencyOption]?
        public var durationInMonths: Int64?
        public var maxRedemptions: Int64?
        public var metadata: [String: String]?
        public var name: String?
        public var percentOff: Double?
        public var redeemBy: Int64?

        public init(
            created: Int64,
            duration: Stripe.Coupon.Duration,
            id: String,
            livemode: Bool,
            timesRedeemed: Int64,
            valid: Bool,
            amountOff: Int64? = nil,
            appliesTo: Stripe.CouponAppliesTo? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            currencyOptions: [String: Stripe.CouponCurrencyOption]? = nil,
            durationInMonths: Int64? = nil,
            maxRedemptions: Int64? = nil,
            metadata: [String: String]? = nil,
            name: String? = nil,
            percentOff: Double? = nil,
            redeemBy: Int64? = nil
        ) {
            self.created = created
            self.duration = duration
            self.id = id
            self.livemode = livemode
            self.timesRedeemed = timesRedeemed
            self.valid = valid
            self.amountOff = amountOff
            self.appliesTo = appliesTo
            self.currency = currency
            self.currencyOptions = currencyOptions
            self.durationInMonths = durationInMonths
            self.maxRedemptions = maxRedemptions
            self.metadata = metadata
            self.name = name
            self.percentOff = percentOff
            self.redeemBy = redeemBy
            self.object = .coupon
        }

        private init(
            created: Int64,
            duration: Stripe.Coupon.Duration,
            id: String,
            livemode: Bool,
            object: Stripe.Coupon.Object,
            timesRedeemed: Int64,
            valid: Bool,
            amountOff: Int64?,
            appliesTo: Stripe.CouponAppliesTo?,
            currency: Coder::Coder.Text<ISO.`4217`.Code>?,
            currencyOptions: [String: Stripe.CouponCurrencyOption]?,
            durationInMonths: Int64?,
            maxRedemptions: Int64?,
            metadata: [String: String]?,
            name: String?,
            percentOff: Double?,
            redeemBy: Int64?
        ) {
            self.created = created
            self.duration = duration
            self.id = id
            self.livemode = livemode
            self.object = object
            self.timesRedeemed = timesRedeemed
            self.valid = valid
            self.amountOff = amountOff
            self.appliesTo = appliesTo
            self.currency = currency
            self.currencyOptions = currencyOptions
            self.durationInMonths = durationInMonths
            self.maxRedemptions = maxRedemptions
            self.metadata = metadata
            self.name = name
            self.percentOff = percentOff
            self.redeemBy = redeemBy
        }
    }
}

extension Stripe.Coupon.Duration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "forever": .forever
            case "once": .once
            case "repeating": .repeating
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .forever: "forever"
        case .once: "once"
        case .repeating: "repeating"
        case .other(let value): value
        }
    }
}

extension Stripe.Coupon.Object {
    public var description: String { rawValue }
}

extension Stripe.Coupon {
    public enum Duration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case forever
        case once
        case repeating
        case other(String)
    }
}

extension Stripe.Coupon {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case coupon
    }
}
