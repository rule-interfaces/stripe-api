public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceTypeKlarna: Hashable, Sendable, JSON.Coded {
        public var backgroundImageUrl: String?
        public var clientToken: String?
        public var firstName: String?
        public var lastName: String?
        public var locale: String?
        public var logoUrl: String?
        public var pageTitle: String?
        public var payLaterAssetUrlsDescriptive: String?
        public var payLaterAssetUrlsStandard: String?
        public var payLaterName: String?
        public var payLaterRedirectUrl: String?
        public var payNowAssetUrlsDescriptive: String?
        public var payNowAssetUrlsStandard: String?
        public var payNowName: String?
        public var payNowRedirectUrl: String?
        public var payOverTimeAssetUrlsDescriptive: String?
        public var payOverTimeAssetUrlsStandard: String?
        public var payOverTimeName: String?
        public var payOverTimeRedirectUrl: String?
        public var paymentMethodCategories: String?
        public var purchaseCountry: String?
        public var purchaseType: String?
        public var redirectUrl: String?
        public var shippingDelay: Int64?
        public var shippingFirstName: String?
        public var shippingLastName: String?

        public init(
            backgroundImageUrl: String? = nil,
            clientToken: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            locale: String? = nil,
            logoUrl: String? = nil,
            pageTitle: String? = nil,
            payLaterAssetUrlsDescriptive: String? = nil,
            payLaterAssetUrlsStandard: String? = nil,
            payLaterName: String? = nil,
            payLaterRedirectUrl: String? = nil,
            payNowAssetUrlsDescriptive: String? = nil,
            payNowAssetUrlsStandard: String? = nil,
            payNowName: String? = nil,
            payNowRedirectUrl: String? = nil,
            payOverTimeAssetUrlsDescriptive: String? = nil,
            payOverTimeAssetUrlsStandard: String? = nil,
            payOverTimeName: String? = nil,
            payOverTimeRedirectUrl: String? = nil,
            paymentMethodCategories: String? = nil,
            purchaseCountry: String? = nil,
            purchaseType: String? = nil,
            redirectUrl: String? = nil,
            shippingDelay: Int64? = nil,
            shippingFirstName: String? = nil,
            shippingLastName: String? = nil
        ) {
            self.backgroundImageUrl = backgroundImageUrl
            self.clientToken = clientToken
            self.firstName = firstName
            self.lastName = lastName
            self.locale = locale
            self.logoUrl = logoUrl
            self.pageTitle = pageTitle
            self.payLaterAssetUrlsDescriptive = payLaterAssetUrlsDescriptive
            self.payLaterAssetUrlsStandard = payLaterAssetUrlsStandard
            self.payLaterName = payLaterName
            self.payLaterRedirectUrl = payLaterRedirectUrl
            self.payNowAssetUrlsDescriptive = payNowAssetUrlsDescriptive
            self.payNowAssetUrlsStandard = payNowAssetUrlsStandard
            self.payNowName = payNowName
            self.payNowRedirectUrl = payNowRedirectUrl
            self.payOverTimeAssetUrlsDescriptive = payOverTimeAssetUrlsDescriptive
            self.payOverTimeAssetUrlsStandard = payOverTimeAssetUrlsStandard
            self.payOverTimeName = payOverTimeName
            self.payOverTimeRedirectUrl = payOverTimeRedirectUrl
            self.paymentMethodCategories = paymentMethodCategories
            self.purchaseCountry = purchaseCountry
            self.purchaseType = purchaseType
            self.redirectUrl = redirectUrl
            self.shippingDelay = shippingDelay
            self.shippingFirstName = shippingFirstName
            self.shippingLastName = shippingLastName
        }
    }
}
