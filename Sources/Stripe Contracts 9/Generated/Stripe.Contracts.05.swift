public import Coder
import Coder_Macros
public import Decimal
public import Form
import Form_Decimal
import Form_ISO_4217
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import ISO_4217
public import Interface
import JSON
import JSON_Decimal
import JSON_ISO_4217
public import Stripe_Types
public import Stripe_Types_7

extension StripeContracts9.TestHelpers.Issuing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authorizations: Authorizations.Interface, Sendable {
        public protocol Interface {
            var fraudChallenges: StripeContracts9.TestHelpers.Issuing.Authorizations.FraudChallenges { get }
            func create(
                _ headers: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.CreateHeaders,
                _ request: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.IssuingAuthorization
            func capture(
                authorization: String,
                _ headers: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.CaptureHeaders,
                _ request: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture
            ) async throws(Stripe.Failure) -> Stripe.IssuingAuthorization
            func expire(
                authorization: String,
                _ headers: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.ExpireHeaders,
                _ request: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Expire
            ) async throws(Stripe.Failure) -> Stripe.IssuingAuthorization
            func finalizeAmount(
                authorization: String,
                _ headers: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmountHeaders,
                _ request: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount
            ) async throws(Stripe.Failure) -> Stripe.IssuingAuthorization
            func increment(
                authorization: String,
                _ headers: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.IncrementHeaders,
                _ request: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Increment
            ) async throws(Stripe.Failure) -> Stripe.IssuingAuthorization
            func reverse(
                authorization: String,
                _ headers: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.ReverseHeaders,
                _ request: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Reverse
            ) async throws(Stripe.Failure) -> Stripe.IssuingAuthorization
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations: HTTP.Interface {}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/test_helpers/issuing/authorizations"
        HTTP.Header.record(StripeContracts9.TestHelpers.Issuing.Authorizations.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.self)
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Capture: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/test_helpers/issuing/authorizations"
        \.authorization
        "capture"
        HTTP.Header.record(StripeContracts9.TestHelpers.Issuing.Authorizations.Request.CaptureHeaders.self)
        HTTP.Body.form(StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.self)
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Expire: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/test_helpers/issuing/authorizations"
        \.authorization
        "expire"
        HTTP.Header.record(StripeContracts9.TestHelpers.Issuing.Authorizations.Request.ExpireHeaders.self)
        HTTP.Body.form(StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Expire.self)
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.FinalizeAmount: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/test_helpers/issuing/authorizations"
        \.authorization
        "finalize_amount"
        HTTP.Header.record(StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmountHeaders.self)
        HTTP.Body.form(StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.self)
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Increment: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/test_helpers/issuing/authorizations"
        \.authorization
        "increment"
        HTTP.Header.record(StripeContracts9.TestHelpers.Issuing.Authorizations.Request.IncrementHeaders.self)
        HTTP.Body.form(StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Increment.self)
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Reverse: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/test_helpers/issuing/authorizations"
        \.authorization
        "reverse"
        HTTP.Header.record(StripeContracts9.TestHelpers.Issuing.Authorizations.Request.ReverseHeaders.self)
        HTTP.Body.form(StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Reverse.self)
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations {
    public enum Request {}
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var card: String
        public var amount: Int64?
        public var amountDetails: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.AmountDetails?
        public var authorizationMethod: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.AuthorizationMethod?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var expand: [String]?
        public var fleet: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fleet?
        public var fraudDisputabilityLikelihood: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.FraudDisputabilityLikelihood?
        public var fuel: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fuel?
        public var isAmountControllable: Bool?
        public var merchantAmount: Int64?
        public var merchantCurrency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var merchantData: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.MerchantData?
        public var networkData: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.NetworkData?
        public var riskAssessment: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.RiskAssessment?
        public var verificationData: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData?
        public var wallet: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Wallet?

        @inline(never)
        public init(
            card: String,
            amount: Int64? = nil,
            amountDetails: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.AmountDetails? = nil,
            authorizationMethod: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.AuthorizationMethod? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            expand: [String]? = nil,
            fleet: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fleet? = nil,
            fraudDisputabilityLikelihood: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.FraudDisputabilityLikelihood? = nil,
            fuel: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fuel? = nil,
            isAmountControllable: Bool? = nil,
            merchantAmount: Int64? = nil,
            merchantCurrency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            merchantData: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.MerchantData? = nil,
            networkData: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.NetworkData? = nil,
            riskAssessment: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.RiskAssessment? = nil,
            verificationData: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData? = nil,
            wallet: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Wallet? = nil
        ) {
            self.card = card
            self.amount = amount
            self.amountDetails = amountDetails
            self.authorizationMethod = authorizationMethod
            self.currency = currency
            self.expand = expand
            self.fleet = fleet
            self.fraudDisputabilityLikelihood = fraudDisputabilityLikelihood
            self.fuel = fuel
            self.isAmountControllable = isAmountControllable
            self.merchantAmount = merchantAmount
            self.merchantCurrency = merchantCurrency
            self.merchantData = merchantData
            self.networkData = networkData
            self.riskAssessment = riskAssessment
            self.verificationData = verificationData
            self.wallet = wallet
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request {
    public struct CaptureHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request {
    @Form(keys: .snake)
    public struct Capture: Hashable, Sendable, Form.Coded {
        public var captureAmount: Int64?
        public var closeAuthorization: Bool?
        public var expand: [String]?
        public var purchaseDetails: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails?

        public init(
            captureAmount: Int64? = nil,
            closeAuthorization: Bool? = nil,
            expand: [String]? = nil,
            purchaseDetails: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails? = nil
        ) {
            self.captureAmount = captureAmount
            self.closeAuthorization = closeAuthorization
            self.expand = expand
            self.purchaseDetails = purchaseDetails
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request {
    public struct ExpireHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request {
    @Form(keys: .snake)
    public struct Expire: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request {
    public struct FinalizeAmountHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request {
    @Form(keys: .snake)
    public struct FinalizeAmount: Hashable, Sendable, Form.Coded {
        public var finalAmount: Int64
        public var expand: [String]?
        public var fleet: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fleet?
        public var fuel: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fuel?

        public init(
            finalAmount: Int64,
            expand: [String]? = nil,
            fleet: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fleet? = nil,
            fuel: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fuel? = nil
        ) {
            self.finalAmount = finalAmount
            self.expand = expand
            self.fleet = fleet
            self.fuel = fuel
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request {
    public struct IncrementHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request {
    @Form(keys: .snake)
    public struct Increment: Hashable, Sendable, Form.Coded {
        public var incrementAmount: Int64
        public var expand: [String]?
        public var isAmountControllable: Bool?

        public init(incrementAmount: Int64, expand: [String]? = nil, isAmountControllable: Bool? = nil) {
            self.incrementAmount = incrementAmount
            self.expand = expand
            self.isAmountControllable = isAmountControllable
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request {
    public struct ReverseHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request {
    @Form(keys: .snake)
    public struct Reverse: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var reverseAmount: Int64?

        public init(expand: [String]? = nil, reverseAmount: Int64? = nil) {
            self.expand = expand
            self.reverseAmount = reverseAmount
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.AuthorizationMethod {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fleet.PurchaseType {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fleet.ReportedBreakdown {
    @Form(keys: .snake)
    public struct Fuel: Hashable, Sendable, Form.Coded {
        public var grossAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(grossAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.grossAmountDecimal = grossAmountDecimal
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fleet.ReportedBreakdown {
    @Form(keys: .snake)
    public struct NonFuel: Hashable, Sendable, Form.Coded {
        public var grossAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(grossAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.grossAmountDecimal = grossAmountDecimal
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fleet.ReportedBreakdown {
    @Form(keys: .snake)
    public struct Tax: Hashable, Sendable, Form.Coded {
        public var localAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var nationalAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(localAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, nationalAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.localAmountDecimal = localAmountDecimal
            self.nationalAmountDecimal = nationalAmountDecimal
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fleet.ServiceType {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fleet {
    @Form(keys: .snake)
    public struct CardholderPromptData: Hashable, Sendable, Form.Coded {
        public var driverId: String?
        public var odometer: Int64?
        public var unspecifiedId: String?
        public var userId: String?
        public var vehicleNumber: String?

        public init(driverId: String? = nil, odometer: Int64? = nil, unspecifiedId: String? = nil, userId: String? = nil, vehicleNumber: String? = nil) {
            self.driverId = driverId
            self.odometer = odometer
            self.unspecifiedId = unspecifiedId
            self.userId = userId
            self.vehicleNumber = vehicleNumber
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fleet {
    public enum PurchaseType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fuelAndNonFuelPurchase = "fuel_and_non_fuel_purchase"
        case fuelPurchase = "fuel_purchase"
        case nonFuelPurchase = "non_fuel_purchase"
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fleet {
    @Form(keys: .snake)
    public struct ReportedBreakdown: Hashable, Sendable, Form.Coded {
        public var fuel: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fleet.ReportedBreakdown.Fuel?
        public var nonFuel: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fleet.ReportedBreakdown.NonFuel?
        public var tax: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fleet.ReportedBreakdown.Tax?

        public init(
            fuel: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fleet.ReportedBreakdown.Fuel? = nil,
            nonFuel: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fleet.ReportedBreakdown.NonFuel? = nil,
            tax: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fleet.ReportedBreakdown.Tax? = nil
        ) {
            self.fuel = fuel
            self.nonFuel = nonFuel
            self.tax = tax
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fleet {
    public enum ServiceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fullService = "full_service"
        case nonFuelTransaction = "non_fuel_transaction"
        case selfService = "self_service"
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.FraudDisputabilityLikelihood {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fuel.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fuel.Unit {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fuel {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case diesel
        case other
        case unleadedPlus = "unleaded_plus"
        case unleadedRegular = "unleaded_regular"
        case unleadedSuper = "unleaded_super"
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fuel {
    public enum Unit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chargingMinute = "charging_minute"
        case imperialGallon = "imperial_gallon"
        case kilogram
        case kilowattHour = "kilowatt_hour"
        case liter
        case other
        case pound
        case usGallon = "us_gallon"
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.MerchantData.Category {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.MerchantData {
    public enum Category: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case acRefrigerationRepair = "ac_refrigeration_repair"
        case accountingBookkeepingServices = "accounting_bookkeeping_services"
        case advertisingServices = "advertising_services"
        case agriculturalCooperative = "agricultural_cooperative"
        case airlinesAirCarriers = "airlines_air_carriers"
        case airportsFlyingFields = "airports_flying_fields"
        case ambulanceServices = "ambulance_services"
        case amusementParksCarnivals = "amusement_parks_carnivals"
        case antiqueReproductions = "antique_reproductions"
        case antiqueShops = "antique_shops"
        case aquariums
        case architecturalSurveyingServices = "architectural_surveying_services"
        case artDealersAndGalleries = "art_dealers_and_galleries"
        case artistsSupplyAndCraftShops = "artists_supply_and_craft_shops"
        case autoAndHomeSupplyStores = "auto_and_home_supply_stores"
        case autoBodyRepairShops = "auto_body_repair_shops"
        case autoPaintShops = "auto_paint_shops"
        case autoServiceShops = "auto_service_shops"
        case automatedCashDisburse = "automated_cash_disburse"
        case automatedFuelDispensers = "automated_fuel_dispensers"
        case automobileAssociations = "automobile_associations"
        case automotivePartsAndAccessoriesStores = "automotive_parts_and_accessories_stores"
        case automotiveTireStores = "automotive_tire_stores"
        case bailAndBondPayments = "bail_and_bond_payments"
        case bakeries
        case bandsOrchestras = "bands_orchestras"
        case barberAndBeautyShops = "barber_and_beauty_shops"
        case bettingCasinoGambling = "betting_casino_gambling"
        case bicycleShops = "bicycle_shops"
        case billiardPoolEstablishments = "billiard_pool_establishments"
        case boatDealers = "boat_dealers"
        case boatRentalsAndLeases = "boat_rentals_and_leases"
        case bookStores = "book_stores"
        case booksPeriodicalsAndNewspapers = "books_periodicals_and_newspapers"
        case bowlingAlleys = "bowling_alleys"
        case busLines = "bus_lines"
        case businessSecretarialSchools = "business_secretarial_schools"
        case buyingShoppingServices = "buying_shopping_services"
        case cableSatelliteAndOtherPayTelevisionAndRadio = "cable_satellite_and_other_pay_television_and_radio"
        case cameraAndPhotographicSupplyStores = "camera_and_photographic_supply_stores"
        case candyNutAndConfectioneryStores = "candy_nut_and_confectionery_stores"
        case carAndTruckDealersNewUsed = "car_and_truck_dealers_new_used"
        case carAndTruckDealersUsedOnly = "car_and_truck_dealers_used_only"
        case carRentalAgencies = "car_rental_agencies"
        case carWashes = "car_washes"
        case carpentryServices = "carpentry_services"
        case carpetUpholsteryCleaning = "carpet_upholstery_cleaning"
        case caterers
        case charitableAndSocialServiceOrganizationsFundraising = "charitable_and_social_service_organizations_fundraising"
        case chemicalsAndAlliedProducts = "chemicals_and_allied_products"
        case childCareServices = "child_care_services"
        case childrensAndInfantsWearStores = "childrens_and_infants_wear_stores"
        case chiropodistsPodiatrists = "chiropodists_podiatrists"
        case chiropractors
        case cigarStoresAndStands = "cigar_stores_and_stands"
        case civicSocialFraternalAssociations = "civic_social_fraternal_associations"
        case cleaningAndMaintenance = "cleaning_and_maintenance"
        case clothingRental = "clothing_rental"
        case collegesUniversities = "colleges_universities"
        case commercialEquipment = "commercial_equipment"
        case commercialFootwear = "commercial_footwear"
        case commercialPhotographyArtAndGraphics = "commercial_photography_art_and_graphics"
        case commuterTransportAndFerries = "commuter_transport_and_ferries"
        case computerNetworkServices = "computer_network_services"
        case computerProgramming = "computer_programming"
        case computerRepair = "computer_repair"
        case computerSoftwareStores = "computer_software_stores"
        case computersPeripheralsAndSoftware = "computers_peripherals_and_software"
        case concreteWorkServices = "concrete_work_services"
        case constructionMaterials = "construction_materials"
        case consultingPublicRelations = "consulting_public_relations"
        case correspondenceSchools = "correspondence_schools"
        case cosmeticStores = "cosmetic_stores"
        case counselingServices = "counseling_services"
        case countryClubs = "country_clubs"
        case courierServices = "courier_services"
        case courtCosts = "court_costs"
        case creditReportingAgencies = "credit_reporting_agencies"
        case cruiseLines = "cruise_lines"
        case dairyProductsStores = "dairy_products_stores"
        case danceHallStudiosSchools = "dance_hall_studios_schools"
        case datingEscortServices = "dating_escort_services"
        case dentistsOrthodontists = "dentists_orthodontists"
        case departmentStores = "department_stores"
        case detectiveAgencies = "detective_agencies"
        case digitalGoodsApplications = "digital_goods_applications"
        case digitalGoodsGames = "digital_goods_games"
        case digitalGoodsLargeVolume = "digital_goods_large_volume"
        case digitalGoodsMedia = "digital_goods_media"
        case directMarketingCatalogMerchant = "direct_marketing_catalog_merchant"
        case directMarketingCombinationCatalogAndRetailMerchant = "direct_marketing_combination_catalog_and_retail_merchant"
        case directMarketingInboundTelemarketing = "direct_marketing_inbound_telemarketing"
        case directMarketingInsuranceServices = "direct_marketing_insurance_services"
        case directMarketingOther = "direct_marketing_other"
        case directMarketingOutboundTelemarketing = "direct_marketing_outbound_telemarketing"
        case directMarketingSubscription = "direct_marketing_subscription"
        case directMarketingTravel = "direct_marketing_travel"
        case discountStores = "discount_stores"
        case doctors
        case doorToDoorSales = "door_to_door_sales"
        case draperyWindowCoveringAndUpholsteryStores = "drapery_window_covering_and_upholstery_stores"
        case drinkingPlaces = "drinking_places"
        case drugStoresAndPharmacies = "drug_stores_and_pharmacies"
        case drugsDrugProprietariesAndDruggistSundries = "drugs_drug_proprietaries_and_druggist_sundries"
        case dryCleaners = "dry_cleaners"
        case durableGoods = "durable_goods"
        case dutyFreeStores = "duty_free_stores"
        case eatingPlacesRestaurants = "eating_places_restaurants"
        case educationalServices = "educational_services"
        case electricRazorStores = "electric_razor_stores"
        case electricVehicleCharging = "electric_vehicle_charging"
        case electricalPartsAndEquipment = "electrical_parts_and_equipment"
        case electricalServices = "electrical_services"
        case electronicsRepairShops = "electronics_repair_shops"
        case electronicsStores = "electronics_stores"
        case elementarySecondarySchools = "elementary_secondary_schools"
        case emergencyServicesGcasVisaUseOnly = "emergency_services_gcas_visa_use_only"
        case employmentTempAgencies = "employment_temp_agencies"
        case equipmentRental = "equipment_rental"
        case exterminatingServices = "exterminating_services"
        case familyClothingStores = "family_clothing_stores"
        case fastFoodRestaurants = "fast_food_restaurants"
        case financialInstitutions = "financial_institutions"
        case finesGovernmentAdministrativeEntities = "fines_government_administrative_entities"
        case fireplaceFireplaceScreensAndAccessoriesStores = "fireplace_fireplace_screens_and_accessories_stores"
        case floorCoveringStores = "floor_covering_stores"
        case florists
        case floristsSuppliesNurseryStockAndFlowers = "florists_supplies_nursery_stock_and_flowers"
        case freezerAndLockerMeatProvisioners = "freezer_and_locker_meat_provisioners"
        case fuelDealersNonAutomotive = "fuel_dealers_non_automotive"
        case funeralServicesCrematories = "funeral_services_crematories"
        case furnitureHomeFurnishingsAndEquipmentStoresExceptAppliances = "furniture_home_furnishings_and_equipment_stores_except_appliances"
        case furnitureRepairRefinishing = "furniture_repair_refinishing"
        case furriersAndFurShops = "furriers_and_fur_shops"
        case generalServices = "general_services"
        case giftCardNoveltyAndSouvenirShops = "gift_card_novelty_and_souvenir_shops"
        case glassPaintAndWallpaperStores = "glass_paint_and_wallpaper_stores"
        case glasswareCrystalStores = "glassware_crystal_stores"
        case golfCoursesPublic = "golf_courses_public"
        case governmentLicensedHorseDogRacingUsRegionOnly = "government_licensed_horse_dog_racing_us_region_only"
        case governmentLicensedOnlineCasionsOnlineGamblingUsRegionOnly = "government_licensed_online_casions_online_gambling_us_region_only"
        case governmentOwnedLotteriesNonUsRegion = "government_owned_lotteries_non_us_region"
        case governmentOwnedLotteriesUsRegionOnly = "government_owned_lotteries_us_region_only"
        case governmentServices = "government_services"
        case groceryStoresSupermarkets = "grocery_stores_supermarkets"
        case hardwareEquipmentAndSupplies = "hardware_equipment_and_supplies"
        case hardwareStores = "hardware_stores"
        case healthAndBeautySpas = "health_and_beauty_spas"
        case hearingAidsSalesAndSupplies = "hearing_aids_sales_and_supplies"
        case heatingPlumbingAC = "heating_plumbing_a_c"
        case hobbyToyAndGameShops = "hobby_toy_and_game_shops"
        case homeSupplyWarehouseStores = "home_supply_warehouse_stores"
        case hospitals
        case hotelsMotelsAndResorts = "hotels_motels_and_resorts"
        case householdApplianceStores = "household_appliance_stores"
        case industrialSupplies = "industrial_supplies"
        case informationRetrievalServices = "information_retrieval_services"
        case insuranceDefault = "insurance_default"
        case insuranceUnderwritingPremiums = "insurance_underwriting_premiums"
        case intraCompanyPurchases = "intra_company_purchases"
        case jewelryStoresWatchesClocksAndSilverwareStores = "jewelry_stores_watches_clocks_and_silverware_stores"
        case landscapingServices = "landscaping_services"
        case laundries
        case laundryCleaningServices = "laundry_cleaning_services"
        case legalServicesAttorneys = "legal_services_attorneys"
        case luggageAndLeatherGoodsStores = "luggage_and_leather_goods_stores"
        case lumberBuildingMaterialsStores = "lumber_building_materials_stores"
        case manualCashDisburse = "manual_cash_disburse"
        case marinasServiceAndSupplies = "marinas_service_and_supplies"
        case marketplaces
        case masonryStoneworkAndPlaster = "masonry_stonework_and_plaster"
        case massageParlors = "massage_parlors"
        case medicalAndDentalLabs = "medical_and_dental_labs"
        case medicalDentalOphthalmicAndHospitalEquipmentAndSupplies = "medical_dental_ophthalmic_and_hospital_equipment_and_supplies"
        case medicalServices = "medical_services"
        case membershipOrganizations = "membership_organizations"
        case mensAndBoysClothingAndAccessoriesStores = "mens_and_boys_clothing_and_accessories_stores"
        case mensWomensClothingStores = "mens_womens_clothing_stores"
        case metalServiceCenters = "metal_service_centers"
        case miscellaneousApparelAndAccessoryShops = "miscellaneous_apparel_and_accessory_shops"
        case miscellaneousAutoDealers = "miscellaneous_auto_dealers"
        case miscellaneousBusinessServices = "miscellaneous_business_services"
        case miscellaneousFoodStores = "miscellaneous_food_stores"
        case miscellaneousGeneralMerchandise = "miscellaneous_general_merchandise"
        case miscellaneousGeneralServices = "miscellaneous_general_services"
        case miscellaneousHomeFurnishingSpecialtyStores = "miscellaneous_home_furnishing_specialty_stores"
        case miscellaneousPublishingAndPrinting = "miscellaneous_publishing_and_printing"
        case miscellaneousRecreationServices = "miscellaneous_recreation_services"
        case miscellaneousRepairShops = "miscellaneous_repair_shops"
        case miscellaneousSpecialtyRetail = "miscellaneous_specialty_retail"
        case mobileHomeDealers = "mobile_home_dealers"
        case motionPictureTheaters = "motion_picture_theaters"
        case motorFreightCarriersAndTrucking = "motor_freight_carriers_and_trucking"
        case motorHomesDealers = "motor_homes_dealers"
        case motorVehicleSuppliesAndNewParts = "motor_vehicle_supplies_and_new_parts"
        case motorcycleShopsAndDealers = "motorcycle_shops_and_dealers"
        case motorcycleShopsDealers = "motorcycle_shops_dealers"
        case musicStoresMusicalInstrumentsPianosAndSheetMusic = "music_stores_musical_instruments_pianos_and_sheet_music"
        case newsDealersAndNewsstands = "news_dealers_and_newsstands"
        case nonFiMoneyOrders = "non_fi_money_orders"
        case nonFiStoredValueCardPurchaseLoad = "non_fi_stored_value_card_purchase_load"
        case nondurableGoods = "nondurable_goods"
        case nurseriesLawnAndGardenSupplyStores = "nurseries_lawn_and_garden_supply_stores"
        case nursingPersonalCare = "nursing_personal_care"
        case officeAndCommercialFurniture = "office_and_commercial_furniture"
        case opticiansEyeglasses = "opticians_eyeglasses"
        case optometristsOphthalmologist = "optometrists_ophthalmologist"
        case orthopedicGoodsProstheticDevices = "orthopedic_goods_prosthetic_devices"
        case osteopaths
        case packageStoresBeerWineAndLiquor = "package_stores_beer_wine_and_liquor"
        case paintsVarnishesAndSupplies = "paints_varnishes_and_supplies"
        case parkingLotsGarages = "parking_lots_garages"
        case passengerRailways = "passenger_railways"
        case pawnShops = "pawn_shops"
        case petShopsPetFoodAndSupplies = "pet_shops_pet_food_and_supplies"
        case petroleumAndPetroleumProducts = "petroleum_and_petroleum_products"
        case photoDeveloping = "photo_developing"
        case photographicPhotocopyMicrofilmEquipmentAndSupplies = "photographic_photocopy_microfilm_equipment_and_supplies"
        case photographicStudios = "photographic_studios"
        case pictureVideoProduction = "picture_video_production"
        case pieceGoodsNotionsAndOtherDryGoods = "piece_goods_notions_and_other_dry_goods"
        case plumbingHeatingEquipmentAndSupplies = "plumbing_heating_equipment_and_supplies"
        case politicalOrganizations = "political_organizations"
        case postalServicesGovernmentOnly = "postal_services_government_only"
        case preciousStonesAndMetalsWatchesAndJewelry = "precious_stones_and_metals_watches_and_jewelry"
        case professionalServices = "professional_services"
        case publicWarehousingAndStorage = "public_warehousing_and_storage"
        case quickCopyReproAndBlueprint = "quick_copy_repro_and_blueprint"
        case railroads
        case realEstateAgentsAndManagersRentals = "real_estate_agents_and_managers_rentals"
        case recordStores = "record_stores"
        case recreationalVehicleRentals = "recreational_vehicle_rentals"
        case religiousGoodsStores = "religious_goods_stores"
        case religiousOrganizations = "religious_organizations"
        case roofingSidingSheetMetal = "roofing_siding_sheet_metal"
        case secretarialSupportServices = "secretarial_support_services"
        case securityBrokersDealers = "security_brokers_dealers"
        case serviceStations = "service_stations"
        case sewingNeedleworkFabricAndPieceGoodsStores = "sewing_needlework_fabric_and_piece_goods_stores"
        case shoeRepairHatCleaning = "shoe_repair_hat_cleaning"
        case shoeStores = "shoe_stores"
        case smallApplianceRepair = "small_appliance_repair"
        case snowmobileDealers = "snowmobile_dealers"
        case specialTradeServices = "special_trade_services"
        case specialtyCleaning = "specialty_cleaning"
        case sportingGoodsStores = "sporting_goods_stores"
        case sportingRecreationCamps = "sporting_recreation_camps"
        case sportsAndRidingApparelStores = "sports_and_riding_apparel_stores"
        case sportsClubsFields = "sports_clubs_fields"
        case stampAndCoinStores = "stamp_and_coin_stores"
        case stationaryOfficeSuppliesPrintingAndWritingPaper = "stationary_office_supplies_printing_and_writing_paper"
        case stationeryStoresOfficeAndSchoolSupplyStores = "stationery_stores_office_and_school_supply_stores"
        case swimmingPoolsSales = "swimming_pools_sales"
        case tUiTravelGermany = "t_ui_travel_germany"
        case tailorsAlterations = "tailors_alterations"
        case taxPaymentsGovernmentAgencies = "tax_payments_government_agencies"
        case taxPreparationServices = "tax_preparation_services"
        case taxicabsLimousines = "taxicabs_limousines"
        case telecommunicationEquipmentAndTelephoneSales = "telecommunication_equipment_and_telephone_sales"
        case telecommunicationServices = "telecommunication_services"
        case telegraphServices = "telegraph_services"
        case tentAndAwningShops = "tent_and_awning_shops"
        case testingLaboratories = "testing_laboratories"
        case theatricalTicketAgencies = "theatrical_ticket_agencies"
        case timeshares
        case tireRetreadingAndRepair = "tire_retreading_and_repair"
        case tollsBridgeFees = "tolls_bridge_fees"
        case touristAttractionsAndExhibits = "tourist_attractions_and_exhibits"
        case towingServices = "towing_services"
        case trailerParksCampgrounds = "trailer_parks_campgrounds"
        case transportationServices = "transportation_services"
        case travelAgenciesTourOperators = "travel_agencies_tour_operators"
        case truckStopIteration = "truck_stop_iteration"
        case truckUtilityTrailerRentals = "truck_utility_trailer_rentals"
        case typesettingPlateMakingAndRelatedServices = "typesetting_plate_making_and_related_services"
        case typewriterStores = "typewriter_stores"
        case uSFederalGovernmentAgenciesOrDepartments = "u_s_federal_government_agencies_or_departments"
        case uniformsCommercialClothing = "uniforms_commercial_clothing"
        case usedMerchandiseAndSecondhandStores = "used_merchandise_and_secondhand_stores"
        case utilities
        case varietyStores = "variety_stores"
        case veterinaryServices = "veterinary_services"
        case videoAmusementGameSupplies = "video_amusement_game_supplies"
        case videoGameArcades = "video_game_arcades"
        case videoTapeRentalStores = "video_tape_rental_stores"
        case vocationalTradeSchools = "vocational_trade_schools"
        case watchJewelryRepair = "watch_jewelry_repair"
        case weldingRepair = "welding_repair"
        case wholesaleClubs = "wholesale_clubs"
        case wigAndToupeeStores = "wig_and_toupee_stores"
        case wiresMoneyOrders = "wires_money_orders"
        case womensAccessoryAndSpecialtyShops = "womens_accessory_and_specialty_shops"
        case womensReadyToWearStores = "womens_ready_to_wear_stores"
        case wreckingAndSalvageYards = "wrecking_and_salvage_yards"
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.RiskAssessment.CardTestingRisk.Level {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.RiskAssessment.CardTestingRisk {
    public enum Level: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case elevated
        case highest
        case low
        case normal
        case notAssessed = "not_assessed"
        case unknown
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.RiskAssessment.FraudRisk.Level {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.RiskAssessment.FraudRisk {
    public enum Level: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case elevated
        case highest
        case low
        case normal
        case notAssessed = "not_assessed"
        case unknown
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.RiskAssessment.MerchantDisputeRisk.Level {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.RiskAssessment.MerchantDisputeRisk {
    public enum Level: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case elevated
        case highest
        case low
        case normal
        case notAssessed = "not_assessed"
        case unknown
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.RiskAssessment {
    @Form(keys: .snake)
    public struct CardTestingRisk: Hashable, Sendable, Form.Coded {
        public var level: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.RiskAssessment.CardTestingRisk.Level
        public var invalidAccountNumberDeclineRatePastHour: Int64?
        public var invalidCredentialsDeclineRatePastHour: Int64?

        public init(
            level: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.RiskAssessment.CardTestingRisk.Level,
            invalidAccountNumberDeclineRatePastHour: Int64? = nil,
            invalidCredentialsDeclineRatePastHour: Int64? = nil
        ) {
            self.level = level
            self.invalidAccountNumberDeclineRatePastHour = invalidAccountNumberDeclineRatePastHour
            self.invalidCredentialsDeclineRatePastHour = invalidCredentialsDeclineRatePastHour
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.RiskAssessment {
    @Form(keys: .snake)
    public struct FraudRisk: Hashable, Sendable, Form.Coded {
        public var level: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.RiskAssessment.FraudRisk.Level
        public var score: Double?

        public init(level: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.RiskAssessment.FraudRisk.Level, score: Double? = nil) {
            self.level = level
            self.score = score
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.RiskAssessment {
    @Form(keys: .snake)
    public struct MerchantDisputeRisk: Hashable, Sendable, Form.Coded {
        public var level: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.RiskAssessment.MerchantDisputeRisk.Level
        public var disputeRate: Int64?

        public init(level: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.RiskAssessment.MerchantDisputeRisk.Level, disputeRate: Int64? = nil) {
            self.level = level
            self.disputeRate = disputeRate
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData.AddressLine1Check {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData.AddressPostalCodeCheck {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData.AuthenticationExemption.ClaimedBy {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData.AuthenticationExemption.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData.AuthenticationExemption {
    public enum ClaimedBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case acquirer
        case issuer
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData.AuthenticationExemption {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case lowValueTransaction = "low_value_transaction"
        case transactionRiskAnalysis = "transaction_risk_analysis"
        case unknown
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData.CvcCheck {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData.ExpiryCheck {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData.ThreeDSecure.Result {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData.ThreeDSecure {
    public enum Result: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case attemptAcknowledged = "attempt_acknowledged"
        case authenticated
        case failed
        case required
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData {
    public enum AddressLine1Check: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case match
        case mismatch
        case notProvided = "not_provided"
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData {
    public enum AddressPostalCodeCheck: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case match
        case mismatch
        case notProvided = "not_provided"
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData {
    @Form(keys: .snake)
    public struct AuthenticationExemption: Hashable, Sendable, Form.Coded {
        public var claimedBy: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData.AuthenticationExemption.ClaimedBy
        public var type: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData.AuthenticationExemption.TypeValue

        public init(
            claimedBy: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData.AuthenticationExemption.ClaimedBy,
            type: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData.AuthenticationExemption.TypeValue
        ) {
            self.claimedBy = claimedBy
            self.type = type
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData {
    public enum CvcCheck: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case match
        case mismatch
        case notProvided = "not_provided"
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData {
    public enum ExpiryCheck: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case match
        case mismatch
        case notProvided = "not_provided"
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData {
    @Form(keys: .snake)
    public struct ThreeDSecure: Hashable, Sendable, Form.Coded {
        public var result: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData.ThreeDSecure.Result

        public init(result: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData.ThreeDSecure.Result) {
            self.result = result
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Wallet {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create {
    @Form(keys: .snake)
    public struct AmountDetails: Hashable, Sendable, Form.Coded {
        public var atmFee: Int64?
        public var cashbackAmount: Int64?

        public init(atmFee: Int64? = nil, cashbackAmount: Int64? = nil) {
            self.atmFee = atmFee
            self.cashbackAmount = cashbackAmount
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create {
    public enum AuthorizationMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chip
        case contactless
        case keyedIn = "keyed_in"
        case online
        case swipe
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create {
    @Form(keys: .snake)
    public struct Fleet: Hashable, Sendable, Form.Coded {
        public var cardholderPromptData: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fleet.CardholderPromptData?
        public var purchaseType: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fleet.PurchaseType?
        public var reportedBreakdown: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fleet.ReportedBreakdown?
        public var serviceType: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fleet.ServiceType?

        public init(
            cardholderPromptData: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fleet.CardholderPromptData? = nil,
            purchaseType: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fleet.PurchaseType? = nil,
            reportedBreakdown: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fleet.ReportedBreakdown? = nil,
            serviceType: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fleet.ServiceType? = nil
        ) {
            self.cardholderPromptData = cardholderPromptData
            self.purchaseType = purchaseType
            self.reportedBreakdown = reportedBreakdown
            self.serviceType = serviceType
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create {
    public enum FraudDisputabilityLikelihood: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case neutral
        case unknown
        case veryLikely = "very_likely"
        case veryUnlikely = "very_unlikely"
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create {
    @Form(keys: .snake)
    public struct Fuel: Hashable, Sendable, Form.Coded {
        public var industryProductCode: String?
        public var quantityDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var type: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fuel.TypeValue?
        public var unit: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fuel.Unit?
        public var unitCostDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            industryProductCode: String? = nil,
            quantityDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            type: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fuel.TypeValue? = nil,
            unit: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.Fuel.Unit? = nil,
            unitCostDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.industryProductCode = industryProductCode
            self.quantityDecimal = quantityDecimal
            self.type = type
            self.unit = unit
            self.unitCostDecimal = unitCostDecimal
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create {
    @Form(keys: .snake)
    public struct MerchantData: Hashable, Sendable, Form.Coded {
        public var category: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.MerchantData.Category?
        public var city: String?
        public var country: String?
        public var name: String?
        public var networkId: String?
        public var postalCode: String?
        public var state: String?
        public var terminalId: String?
        public var url: String?

        public init(
            category: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.MerchantData.Category? = nil,
            city: String? = nil,
            country: String? = nil,
            name: String? = nil,
            networkId: String? = nil,
            postalCode: String? = nil,
            state: String? = nil,
            terminalId: String? = nil,
            url: String? = nil
        ) {
            self.category = category
            self.city = city
            self.country = country
            self.name = name
            self.networkId = networkId
            self.postalCode = postalCode
            self.state = state
            self.terminalId = terminalId
            self.url = url
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create {
    @Form(keys: .snake)
    public struct NetworkData: Hashable, Sendable, Form.Coded {
        public var acquiringInstitutionId: String?

        public init(acquiringInstitutionId: String? = nil) {
            self.acquiringInstitutionId = acquiringInstitutionId
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create {
    @Form(keys: .snake)
    public struct RiskAssessment: Hashable, Sendable, Form.Coded {
        public var cardTestingRisk: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.RiskAssessment.CardTestingRisk?
        public var fraudRisk: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.RiskAssessment.FraudRisk?
        public var merchantDisputeRisk: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.RiskAssessment.MerchantDisputeRisk?

        public init(
            cardTestingRisk: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.RiskAssessment.CardTestingRisk? = nil,
            fraudRisk: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.RiskAssessment.FraudRisk? = nil,
            merchantDisputeRisk: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.RiskAssessment.MerchantDisputeRisk? = nil
        ) {
            self.cardTestingRisk = cardTestingRisk
            self.fraudRisk = fraudRisk
            self.merchantDisputeRisk = merchantDisputeRisk
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create {
    @Form(keys: .snake)
    public struct VerificationData: Hashable, Sendable, Form.Coded {
        public var addressLine1Check: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData.AddressLine1Check?
        public var addressPostalCodeCheck: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData.AddressPostalCodeCheck?
        public var authenticationExemption: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData.AuthenticationExemption?
        public var cvcCheck: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData.CvcCheck?
        public var expiryCheck: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData.ExpiryCheck?
        public var threeDSecure: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData.ThreeDSecure?

        public init(
            addressLine1Check: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData.AddressLine1Check? = nil,
            addressPostalCodeCheck: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData.AddressPostalCodeCheck? = nil,
            authenticationExemption: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData.AuthenticationExemption? = nil,
            cvcCheck: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData.CvcCheck? = nil,
            expiryCheck: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData.ExpiryCheck? = nil,
            threeDSecure: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create.VerificationData.ThreeDSecure? = nil
        ) {
            self.addressLine1Check = addressLine1Check
            self.addressPostalCodeCheck = addressPostalCodeCheck
            self.authenticationExemption = authenticationExemption
            self.cvcCheck = cvcCheck
            self.expiryCheck = expiryCheck
            self.threeDSecure = threeDSecure
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Create {
    public enum Wallet: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case applePay = "apple_pay"
        case googlePay = "google_pay"
        case samsungPay = "samsung_pay"
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.CaptureHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.CaptureHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fleet.PurchaseType {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fleet.ReportedBreakdown {
    @Form(keys: .snake)
    public struct Fuel: Hashable, Sendable, Form.Coded {
        public var grossAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(grossAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.grossAmountDecimal = grossAmountDecimal
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fleet.ReportedBreakdown {
    @Form(keys: .snake)
    public struct NonFuel: Hashable, Sendable, Form.Coded {
        public var grossAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(grossAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.grossAmountDecimal = grossAmountDecimal
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fleet.ReportedBreakdown {
    @Form(keys: .snake)
    public struct Tax: Hashable, Sendable, Form.Coded {
        public var localAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var nationalAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(localAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, nationalAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.localAmountDecimal = localAmountDecimal
            self.nationalAmountDecimal = nationalAmountDecimal
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fleet.ServiceType {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fleet {
    @Form(keys: .snake)
    public struct CardholderPromptData: Hashable, Sendable, Form.Coded {
        public var driverId: String?
        public var odometer: Int64?
        public var unspecifiedId: String?
        public var userId: String?
        public var vehicleNumber: String?

        public init(driverId: String? = nil, odometer: Int64? = nil, unspecifiedId: String? = nil, userId: String? = nil, vehicleNumber: String? = nil) {
            self.driverId = driverId
            self.odometer = odometer
            self.unspecifiedId = unspecifiedId
            self.userId = userId
            self.vehicleNumber = vehicleNumber
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fleet {
    public enum PurchaseType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fuelAndNonFuelPurchase = "fuel_and_non_fuel_purchase"
        case fuelPurchase = "fuel_purchase"
        case nonFuelPurchase = "non_fuel_purchase"
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fleet {
    @Form(keys: .snake)
    public struct ReportedBreakdown: Hashable, Sendable, Form.Coded {
        public var fuel: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fleet.ReportedBreakdown.Fuel?
        public var nonFuel: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fleet.ReportedBreakdown.NonFuel?
        public var tax: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fleet.ReportedBreakdown.Tax?

        public init(
            fuel: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fleet.ReportedBreakdown.Fuel? = nil,
            nonFuel: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fleet.ReportedBreakdown.NonFuel? = nil,
            tax: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fleet.ReportedBreakdown.Tax? = nil
        ) {
            self.fuel = fuel
            self.nonFuel = nonFuel
            self.tax = tax
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fleet {
    public enum ServiceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fullService = "full_service"
        case nonFuelTransaction = "non_fuel_transaction"
        case selfService = "self_service"
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Flight {
    @Form(keys: .snake)
    public struct Segments: Hashable, Sendable, Form.Coded {
        public var arrivalAirportCode: String?
        public var carrier: String?
        public var departureAirportCode: String?
        public var flightNumber: String?
        public var serviceClass: String?
        public var stopoverAllowed: Bool?

        public init(
            arrivalAirportCode: String? = nil,
            carrier: String? = nil,
            departureAirportCode: String? = nil,
            flightNumber: String? = nil,
            serviceClass: String? = nil,
            stopoverAllowed: Bool? = nil
        ) {
            self.arrivalAirportCode = arrivalAirportCode
            self.carrier = carrier
            self.departureAirportCode = departureAirportCode
            self.flightNumber = flightNumber
            self.serviceClass = serviceClass
            self.stopoverAllowed = stopoverAllowed
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fuel.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fuel.Unit {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fuel {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case diesel
        case other
        case unleadedPlus = "unleaded_plus"
        case unleadedRegular = "unleaded_regular"
        case unleadedSuper = "unleaded_super"
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fuel {
    public enum Unit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chargingMinute = "charging_minute"
        case imperialGallon = "imperial_gallon"
        case kilogram
        case kilowattHour = "kilowatt_hour"
        case liter
        case other
        case pound
        case usGallon = "us_gallon"
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails {
    @Form(keys: .snake)
    public struct Fleet: Hashable, Sendable, Form.Coded {
        public var cardholderPromptData: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fleet.CardholderPromptData?
        public var purchaseType: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fleet.PurchaseType?
        public var reportedBreakdown: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fleet.ReportedBreakdown?
        public var serviceType: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fleet.ServiceType?

        public init(
            cardholderPromptData: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fleet.CardholderPromptData? = nil,
            purchaseType: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fleet.PurchaseType? = nil,
            reportedBreakdown: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fleet.ReportedBreakdown? = nil,
            serviceType: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fleet.ServiceType? = nil
        ) {
            self.cardholderPromptData = cardholderPromptData
            self.purchaseType = purchaseType
            self.reportedBreakdown = reportedBreakdown
            self.serviceType = serviceType
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails {
    @Form(keys: .snake)
    public struct Flight: Hashable, Sendable, Form.Coded {
        public var departureAt: Int64?
        public var passengerName: String?
        public var refundable: Bool?
        public var segments: [StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Flight.Segments]?
        public var travelAgency: String?

        public init(
            departureAt: Int64? = nil,
            passengerName: String? = nil,
            refundable: Bool? = nil,
            segments: [StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Flight.Segments]? = nil,
            travelAgency: String? = nil
        ) {
            self.departureAt = departureAt
            self.passengerName = passengerName
            self.refundable = refundable
            self.segments = segments
            self.travelAgency = travelAgency
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails {
    @Form(keys: .snake)
    public struct Fuel: Hashable, Sendable, Form.Coded {
        public var industryProductCode: String?
        public var quantityDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var type: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fuel.TypeValue?
        public var unit: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fuel.Unit?
        public var unitCostDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            industryProductCode: String? = nil,
            quantityDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            type: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fuel.TypeValue? = nil,
            unit: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fuel.Unit? = nil,
            unitCostDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.industryProductCode = industryProductCode
            self.quantityDecimal = quantityDecimal
            self.type = type
            self.unit = unit
            self.unitCostDecimal = unitCostDecimal
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails {
    @Form(keys: .snake)
    public struct Lodging: Hashable, Sendable, Form.Coded {
        public var checkInAt: Int64?
        public var nights: Int64?

        public init(checkInAt: Int64? = nil, nights: Int64? = nil) {
            self.checkInAt = checkInAt
            self.nights = nights
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails {
    @Form(keys: .snake)
    public struct Receipt: Hashable, Sendable, Form.Coded {
        public var description: String?
        public var quantity: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var total: Int64?
        public var unitCost: Int64?

        public init(description: String? = nil, quantity: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, total: Int64? = nil, unitCost: Int64? = nil) {
            self.description = description
            self.quantity = quantity
            self.total = total
            self.unitCost = unitCost
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture {
    @Form(keys: .snake)
    public struct PurchaseDetails: Hashable, Sendable, Form.Coded {
        public var fleet: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fleet?
        public var flight: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Flight?
        public var fuel: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fuel?
        public var lodging: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Lodging?
        public var receipt: [StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Receipt]?
        public var reference: String?

        public init(
            fleet: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fleet? = nil,
            flight: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Flight? = nil,
            fuel: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Fuel? = nil,
            lodging: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Lodging? = nil,
            receipt: [StripeContracts9.TestHelpers.Issuing.Authorizations.Request.Capture.PurchaseDetails.Receipt]? = nil,
            reference: String? = nil
        ) {
            self.fleet = fleet
            self.flight = flight
            self.fuel = fuel
            self.lodging = lodging
            self.receipt = receipt
            self.reference = reference
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.ExpireHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.ExpireHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmountHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmountHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fleet.PurchaseType {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fleet.ReportedBreakdown {
    @Form(keys: .snake)
    public struct Fuel: Hashable, Sendable, Form.Coded {
        public var grossAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(grossAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.grossAmountDecimal = grossAmountDecimal
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fleet.ReportedBreakdown {
    @Form(keys: .snake)
    public struct NonFuel: Hashable, Sendable, Form.Coded {
        public var grossAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(grossAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.grossAmountDecimal = grossAmountDecimal
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fleet.ReportedBreakdown {
    @Form(keys: .snake)
    public struct Tax: Hashable, Sendable, Form.Coded {
        public var localAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var nationalAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(localAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, nationalAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.localAmountDecimal = localAmountDecimal
            self.nationalAmountDecimal = nationalAmountDecimal
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fleet.ServiceType {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fleet {
    @Form(keys: .snake)
    public struct CardholderPromptData: Hashable, Sendable, Form.Coded {
        public var driverId: String?
        public var odometer: Int64?
        public var unspecifiedId: String?
        public var userId: String?
        public var vehicleNumber: String?

        public init(driverId: String? = nil, odometer: Int64? = nil, unspecifiedId: String? = nil, userId: String? = nil, vehicleNumber: String? = nil) {
            self.driverId = driverId
            self.odometer = odometer
            self.unspecifiedId = unspecifiedId
            self.userId = userId
            self.vehicleNumber = vehicleNumber
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fleet {
    public enum PurchaseType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fuelAndNonFuelPurchase = "fuel_and_non_fuel_purchase"
        case fuelPurchase = "fuel_purchase"
        case nonFuelPurchase = "non_fuel_purchase"
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fleet {
    @Form(keys: .snake)
    public struct ReportedBreakdown: Hashable, Sendable, Form.Coded {
        public var fuel: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fleet.ReportedBreakdown.Fuel?
        public var nonFuel: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fleet.ReportedBreakdown.NonFuel?
        public var tax: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fleet.ReportedBreakdown.Tax?

        public init(
            fuel: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fleet.ReportedBreakdown.Fuel? = nil,
            nonFuel: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fleet.ReportedBreakdown.NonFuel? = nil,
            tax: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fleet.ReportedBreakdown.Tax? = nil
        ) {
            self.fuel = fuel
            self.nonFuel = nonFuel
            self.tax = tax
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fleet {
    public enum ServiceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fullService = "full_service"
        case nonFuelTransaction = "non_fuel_transaction"
        case selfService = "self_service"
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fuel.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fuel.Unit {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fuel {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case diesel
        case other
        case unleadedPlus = "unleaded_plus"
        case unleadedRegular = "unleaded_regular"
        case unleadedSuper = "unleaded_super"
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fuel {
    public enum Unit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chargingMinute = "charging_minute"
        case imperialGallon = "imperial_gallon"
        case kilogram
        case kilowattHour = "kilowatt_hour"
        case liter
        case other
        case pound
        case usGallon = "us_gallon"
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount {
    @Form(keys: .snake)
    public struct Fleet: Hashable, Sendable, Form.Coded {
        public var cardholderPromptData: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fleet.CardholderPromptData?
        public var purchaseType: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fleet.PurchaseType?
        public var reportedBreakdown: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fleet.ReportedBreakdown?
        public var serviceType: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fleet.ServiceType?

        public init(
            cardholderPromptData: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fleet.CardholderPromptData? = nil,
            purchaseType: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fleet.PurchaseType? = nil,
            reportedBreakdown: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fleet.ReportedBreakdown? = nil,
            serviceType: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fleet.ServiceType? = nil
        ) {
            self.cardholderPromptData = cardholderPromptData
            self.purchaseType = purchaseType
            self.reportedBreakdown = reportedBreakdown
            self.serviceType = serviceType
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount {
    @Form(keys: .snake)
    public struct Fuel: Hashable, Sendable, Form.Coded {
        public var industryProductCode: String?
        public var quantityDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var type: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fuel.TypeValue?
        public var unit: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fuel.Unit?
        public var unitCostDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            industryProductCode: String? = nil,
            quantityDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            type: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fuel.TypeValue? = nil,
            unit: StripeContracts9.TestHelpers.Issuing.Authorizations.Request.FinalizeAmount.Fuel.Unit? = nil,
            unitCostDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.industryProductCode = industryProductCode
            self.quantityDecimal = quantityDecimal
            self.type = type
            self.unit = unit
            self.unitCostDecimal = unitCostDecimal
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.IncrementHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.IncrementHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.ReverseHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.Request.ReverseHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
