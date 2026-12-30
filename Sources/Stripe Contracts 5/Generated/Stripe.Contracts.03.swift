import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_6

extension StripeContracts5.Issuing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cards: Cards.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts5.Issuing.Cards.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts5.Issuing.Cards.Reply.List
            func create(_ headers: StripeContracts5.Issuing.Cards.Request.CreateHeaders, _ request: StripeContracts5.Issuing.Cards.Request.Create) async throws(Stripe.Failure) -> Stripe.IssuingCard
            func get(card: String, _ query: StripeContracts5.Issuing.Cards.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.IssuingCard
            func update(
                card: String,
                _ headers: StripeContracts5.Issuing.Cards.Request.UpdateHeaders,
                _ request: StripeContracts5.Issuing.Cards.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.IssuingCard
        }
    }
}

extension StripeContracts5.Issuing.Cards: HTTP.Interface {}

extension StripeContracts5.Issuing.Cards.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/issuing/cards"
        HTTP.Query.form(StripeContracts5.Issuing.Cards.Request.ListQuery.self)
    }
}

extension StripeContracts5.Issuing.Cards.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/issuing/cards"
        HTTP.Header.record(StripeContracts5.Issuing.Cards.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts5.Issuing.Cards.Request.Create.self)
    }
}

extension StripeContracts5.Issuing.Cards.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/issuing/cards"
        \.card
        HTTP.Query.form(StripeContracts5.Issuing.Cards.Request.GetQuery.self)
    }
}

extension StripeContracts5.Issuing.Cards.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/issuing/cards"
        \.card
        HTTP.Header.record(StripeContracts5.Issuing.Cards.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts5.Issuing.Cards.Request.Update.self)
    }
}

extension StripeContracts5.Issuing.Cards {
    public enum Request {}
}

extension StripeContracts5.Issuing.Cards.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cardholder: String?
        public var created: StripeContracts5.Issuing.Cards.Request.ListQuery.Created?
        public var endingBefore: String?
        public var expMonth: Int64?
        public var expYear: Int64?
        public var expand: [String]?
        public var last4: String?
        public var limit: Int64?
        public var personalizationDesign: String?
        public var startingAfter: String?
        public var status: StripeContracts5.Issuing.Cards.Request.ListQuery.Status?
        public var type: StripeContracts5.Issuing.Cards.Request.ListQuery.TypeValue?

        public init(
            cardholder: String? = nil,
            created: StripeContracts5.Issuing.Cards.Request.ListQuery.Created? = nil,
            endingBefore: String? = nil,
            expMonth: Int64? = nil,
            expYear: Int64? = nil,
            expand: [String]? = nil,
            last4: String? = nil,
            limit: Int64? = nil,
            personalizationDesign: String? = nil,
            startingAfter: String? = nil,
            status: StripeContracts5.Issuing.Cards.Request.ListQuery.Status? = nil,
            type: StripeContracts5.Issuing.Cards.Request.ListQuery.TypeValue? = nil
        ) {
            self.cardholder = cardholder
            self.created = created
            self.endingBefore = endingBefore
            self.expMonth = expMonth
            self.expYear = expYear
            self.expand = expand
            self.last4 = last4
            self.limit = limit
            self.personalizationDesign = personalizationDesign
            self.startingAfter = startingAfter
            self.status = status
            self.type = type
        }
    }
}

extension StripeContracts5.Issuing.Cards.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.Issuing.Cards.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var currency: String
        public var type: StripeContracts5.Issuing.Cards.Request.Create.TypeValue
        public var cardholder: String?
        public var expMonth: Int64?
        public var expYear: Int64?
        public var expand: [String]?
        public var financialAccount: String?
        public var lifecycleControls: StripeContracts5.Issuing.Cards.Request.Create.LifecycleControls?
        public var metadata: [String: String]?
        public var personalizationDesign: String?
        public var pin: StripeContracts5.Issuing.Cards.Request.Create.Pin?
        public var replacementFor: String?
        public var replacementReason: StripeContracts5.Issuing.Cards.Request.Create.ReplacementReason?
        public var secondLine: Stripe.Change<String>?
        public var shipping: StripeContracts5.Issuing.Cards.Request.Create.Shipping?
        public var spendingControls: StripeContracts5.Issuing.Cards.Request.Create.SpendingControls?
        public var status: StripeContracts5.Issuing.Cards.Request.Create.Status?

        public init(
            currency: String,
            type: StripeContracts5.Issuing.Cards.Request.Create.TypeValue,
            cardholder: String? = nil,
            expMonth: Int64? = nil,
            expYear: Int64? = nil,
            expand: [String]? = nil,
            financialAccount: String? = nil,
            lifecycleControls: StripeContracts5.Issuing.Cards.Request.Create.LifecycleControls? = nil,
            metadata: [String: String]? = nil,
            personalizationDesign: String? = nil,
            pin: StripeContracts5.Issuing.Cards.Request.Create.Pin? = nil,
            replacementFor: String? = nil,
            replacementReason: StripeContracts5.Issuing.Cards.Request.Create.ReplacementReason? = nil,
            secondLine: Stripe.Change<String>? = nil,
            shipping: StripeContracts5.Issuing.Cards.Request.Create.Shipping? = nil,
            spendingControls: StripeContracts5.Issuing.Cards.Request.Create.SpendingControls? = nil,
            status: StripeContracts5.Issuing.Cards.Request.Create.Status? = nil
        ) {
            self.currency = currency
            self.type = type
            self.cardholder = cardholder
            self.expMonth = expMonth
            self.expYear = expYear
            self.expand = expand
            self.financialAccount = financialAccount
            self.lifecycleControls = lifecycleControls
            self.metadata = metadata
            self.personalizationDesign = personalizationDesign
            self.pin = pin
            self.replacementFor = replacementFor
            self.replacementReason = replacementReason
            self.secondLine = secondLine
            self.shipping = shipping
            self.spendingControls = spendingControls
            self.status = status
        }
    }
}

extension StripeContracts5.Issuing.Cards.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts5.Issuing.Cards.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.Issuing.Cards.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var cancellationReason: StripeContracts5.Issuing.Cards.Request.Update.CancellationReason?
        public var expand: [String]?
        public var financialAccount: String?
        public var metadata: Stripe.Change<[String: String]>?
        public var personalizationDesign: String?
        public var pin: StripeContracts5.Issuing.Cards.Request.Update.Pin?
        public var shipping: StripeContracts5.Issuing.Cards.Request.Update.Shipping?
        public var spendingControls: StripeContracts5.Issuing.Cards.Request.Update.SpendingControls?
        public var status: StripeContracts5.Issuing.Cards.Request.Update.Status?

        public init(
            cancellationReason: StripeContracts5.Issuing.Cards.Request.Update.CancellationReason? = nil,
            expand: [String]? = nil,
            financialAccount: String? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            personalizationDesign: String? = nil,
            pin: StripeContracts5.Issuing.Cards.Request.Update.Pin? = nil,
            shipping: StripeContracts5.Issuing.Cards.Request.Update.Shipping? = nil,
            spendingControls: StripeContracts5.Issuing.Cards.Request.Update.SpendingControls? = nil,
            status: StripeContracts5.Issuing.Cards.Request.Update.Status? = nil
        ) {
            self.cancellationReason = cancellationReason
            self.expand = expand
            self.financialAccount = financialAccount
            self.metadata = metadata
            self.personalizationDesign = personalizationDesign
            self.pin = pin
            self.shipping = shipping
            self.spendingControls = spendingControls
            self.status = status
        }
    }
}

extension StripeContracts5.Issuing.Cards {
    public enum Reply {}
}

extension StripeContracts5.Issuing.Cards.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.IssuingCard]
        public var hasMore: Bool
        public let object: StripeContracts5.Issuing.Cards.Reply.List.Object
        public var url: String

        public init(data: [Stripe.IssuingCard], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.IssuingCard], hasMore: Bool, object: StripeContracts5.Issuing.Cards.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts5.Issuing.Cards.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts5.Issuing.Cards.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts5.Issuing.Cards.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts5.Issuing.Cards.Request.ListQuery.Created {
    @Form(keys: .snake)
    public struct RangeQuerySpecs: Hashable, Sendable, Form.Coded {
        public var gt: Int64?
        public var gte: Int64?
        public var lt: Int64?
        public var lte: Int64?

        public init(gt: Int64? = nil, gte: Int64? = nil, lt: Int64? = nil, lte: Int64? = nil) {
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
        }
    }
}

extension StripeContracts5.Issuing.Cards.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Cards.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Cards.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts5.Issuing.Cards.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts5.Issuing.Cards.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case canceled
        case inactive
    }
}

extension StripeContracts5.Issuing.Cards.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case physical
        case virtual
    }
}

extension StripeContracts5.Issuing.Cards.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Cards.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts5.Issuing.Cards.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts5.Issuing.Cards.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.Issuing.Cards.Request.Create.LifecycleControls {
    @Form(keys: .snake)
    public struct CancelAfter: Hashable, Sendable, Form.Coded {
        public var paymentCount: Int64

        public init(paymentCount: Int64) {
            self.paymentCount = paymentCount
        }
    }
}

extension StripeContracts5.Issuing.Cards.Request.Create.ReplacementReason {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Cards.Request.Create.Shipping.AddressValidation.Mode {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Cards.Request.Create.Shipping.AddressValidation {
    public enum Mode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case disabled
        case normalizationOnly = "normalization_only"
        case validationAndNormalization = "validation_and_normalization"
    }
}

extension StripeContracts5.Issuing.Cards.Request.Create.Shipping.Service {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Cards.Request.Create.Shipping.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Cards.Request.Create.Shipping {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var city: String
        public var country: String
        public var line1: String
        public var postalCode: String
        public var line2: String?
        public var state: String?

        public init(city: String, country: String, line1: String, postalCode: String, line2: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.postalCode = postalCode
            self.line2 = line2
            self.state = state
        }
    }
}

extension StripeContracts5.Issuing.Cards.Request.Create.Shipping {
    @Form(keys: .snake)
    public struct AddressValidation: Hashable, Sendable, Form.Coded {
        public var mode: StripeContracts5.Issuing.Cards.Request.Create.Shipping.AddressValidation.Mode

        public init(mode: StripeContracts5.Issuing.Cards.Request.Create.Shipping.AddressValidation.Mode) {
            self.mode = mode
        }
    }
}

extension StripeContracts5.Issuing.Cards.Request.Create.Shipping {
    @Form(keys: .snake)
    public struct Customs: Hashable, Sendable, Form.Coded {
        public var eoriNumber: String?

        public init(eoriNumber: String? = nil) {
            self.eoriNumber = eoriNumber
        }
    }
}

extension StripeContracts5.Issuing.Cards.Request.Create.Shipping {
    public enum Service: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case express
        case priority
        case standard
    }
}

extension StripeContracts5.Issuing.Cards.Request.Create.Shipping {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bulk
        case individual
    }
}

extension StripeContracts5.Issuing.Cards.Request.Create.SpendingControls.AllowedCardPresences {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Cards.Request.Create.SpendingControls.AllowedCategories {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Cards.Request.Create.SpendingControls.BlockedCardPresences {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Cards.Request.Create.SpendingControls.BlockedCategories {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Cards.Request.Create.SpendingControls.SpendingLimits.Categories {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Cards.Request.Create.SpendingControls.SpendingLimits.Interval {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Cards.Request.Create.SpendingControls.SpendingLimits {
    public enum Categories: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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
        case miscellaneous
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

extension StripeContracts5.Issuing.Cards.Request.Create.SpendingControls.SpendingLimits {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case allTime = "all_time"
        case daily
        case monthly
        case perAuthorization = "per_authorization"
        case weekly
        case yearly
    }
}

extension StripeContracts5.Issuing.Cards.Request.Create.SpendingControls {
    public enum AllowedCardPresences: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notPresent = "not_present"
        case present
    }
}

extension StripeContracts5.Issuing.Cards.Request.Create.SpendingControls {
    public enum AllowedCategories: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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
        case miscellaneous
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

extension StripeContracts5.Issuing.Cards.Request.Create.SpendingControls {
    public enum BlockedCardPresences: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notPresent = "not_present"
        case present
    }
}

extension StripeContracts5.Issuing.Cards.Request.Create.SpendingControls {
    public enum BlockedCategories: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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
        case miscellaneous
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

extension StripeContracts5.Issuing.Cards.Request.Create.SpendingControls {
    @Form(keys: .snake)
    public struct SpendingLimits: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var interval: StripeContracts5.Issuing.Cards.Request.Create.SpendingControls.SpendingLimits.Interval
        public var categories: [StripeContracts5.Issuing.Cards.Request.Create.SpendingControls.SpendingLimits.Categories]?

        public init(
            amount: Int64,
            interval: StripeContracts5.Issuing.Cards.Request.Create.SpendingControls.SpendingLimits.Interval,
            categories: [StripeContracts5.Issuing.Cards.Request.Create.SpendingControls.SpendingLimits.Categories]? = nil
        ) {
            self.amount = amount
            self.interval = interval
            self.categories = categories
        }
    }
}

extension StripeContracts5.Issuing.Cards.Request.Create.Status {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Cards.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Cards.Request.Create {
    @Form(keys: .snake)
    public struct LifecycleControls: Hashable, Sendable, Form.Coded {
        public var cancelAfter: StripeContracts5.Issuing.Cards.Request.Create.LifecycleControls.CancelAfter

        public init(cancelAfter: StripeContracts5.Issuing.Cards.Request.Create.LifecycleControls.CancelAfter) {
            self.cancelAfter = cancelAfter
        }
    }
}

extension StripeContracts5.Issuing.Cards.Request.Create {
    @Form(keys: .snake)
    public struct Pin: Hashable, Sendable, Form.Coded {
        public var encryptedNumber: String?

        public init(encryptedNumber: String? = nil) {
            self.encryptedNumber = encryptedNumber
        }
    }
}

extension StripeContracts5.Issuing.Cards.Request.Create {
    public enum ReplacementReason: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case damaged
        case expired
        case lost
        case stolen
    }
}

extension StripeContracts5.Issuing.Cards.Request.Create {
    @Form(keys: .snake)
    public struct Shipping: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts5.Issuing.Cards.Request.Create.Shipping.Address
        public var name: String
        public var addressValidation: StripeContracts5.Issuing.Cards.Request.Create.Shipping.AddressValidation?
        public var businessName: String?
        public var customs: StripeContracts5.Issuing.Cards.Request.Create.Shipping.Customs?
        public var phoneNumber: String?
        public var requireSignature: Bool?
        public var service: StripeContracts5.Issuing.Cards.Request.Create.Shipping.Service?
        public var type: StripeContracts5.Issuing.Cards.Request.Create.Shipping.TypeValue?

        public init(
            address: StripeContracts5.Issuing.Cards.Request.Create.Shipping.Address,
            name: String,
            addressValidation: StripeContracts5.Issuing.Cards.Request.Create.Shipping.AddressValidation? = nil,
            businessName: String? = nil,
            customs: StripeContracts5.Issuing.Cards.Request.Create.Shipping.Customs? = nil,
            phoneNumber: String? = nil,
            requireSignature: Bool? = nil,
            service: StripeContracts5.Issuing.Cards.Request.Create.Shipping.Service? = nil,
            type: StripeContracts5.Issuing.Cards.Request.Create.Shipping.TypeValue? = nil
        ) {
            self.address = address
            self.name = name
            self.addressValidation = addressValidation
            self.businessName = businessName
            self.customs = customs
            self.phoneNumber = phoneNumber
            self.requireSignature = requireSignature
            self.service = service
            self.type = type
        }
    }
}

extension StripeContracts5.Issuing.Cards.Request.Create {
    @Form(keys: .snake)
    public struct SpendingControls: Hashable, Sendable, Form.Coded {
        public var allowedCardPresences: [StripeContracts5.Issuing.Cards.Request.Create.SpendingControls.AllowedCardPresences]?
        public var allowedCategories: [StripeContracts5.Issuing.Cards.Request.Create.SpendingControls.AllowedCategories]?
        public var allowedMerchantCountries: [String]?
        public var blockedCardPresences: [StripeContracts5.Issuing.Cards.Request.Create.SpendingControls.BlockedCardPresences]?
        public var blockedCategories: [StripeContracts5.Issuing.Cards.Request.Create.SpendingControls.BlockedCategories]?
        public var blockedMerchantCountries: [String]?
        public var spendingLimits: [StripeContracts5.Issuing.Cards.Request.Create.SpendingControls.SpendingLimits]?

        public init(
            allowedCardPresences: [StripeContracts5.Issuing.Cards.Request.Create.SpendingControls.AllowedCardPresences]? = nil,
            allowedCategories: [StripeContracts5.Issuing.Cards.Request.Create.SpendingControls.AllowedCategories]? = nil,
            allowedMerchantCountries: [String]? = nil,
            blockedCardPresences: [StripeContracts5.Issuing.Cards.Request.Create.SpendingControls.BlockedCardPresences]? = nil,
            blockedCategories: [StripeContracts5.Issuing.Cards.Request.Create.SpendingControls.BlockedCategories]? = nil,
            blockedMerchantCountries: [String]? = nil,
            spendingLimits: [StripeContracts5.Issuing.Cards.Request.Create.SpendingControls.SpendingLimits]? = nil
        ) {
            self.allowedCardPresences = allowedCardPresences
            self.allowedCategories = allowedCategories
            self.allowedMerchantCountries = allowedMerchantCountries
            self.blockedCardPresences = blockedCardPresences
            self.blockedCategories = blockedCategories
            self.blockedMerchantCountries = blockedMerchantCountries
            self.spendingLimits = spendingLimits
        }
    }
}

extension StripeContracts5.Issuing.Cards.Request.Create {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case inactive
    }
}

extension StripeContracts5.Issuing.Cards.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case physical
        case virtual
    }
}

extension StripeContracts5.Issuing.Cards.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts5.Issuing.Cards.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.Issuing.Cards.Request.Update.CancellationReason {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Cards.Request.Update.Shipping.AddressValidation.Mode {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Cards.Request.Update.Shipping.AddressValidation {
    public enum Mode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case disabled
        case normalizationOnly = "normalization_only"
        case validationAndNormalization = "validation_and_normalization"
    }
}

extension StripeContracts5.Issuing.Cards.Request.Update.Shipping.Service {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Cards.Request.Update.Shipping.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Cards.Request.Update.Shipping {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var city: String
        public var country: String
        public var line1: String
        public var postalCode: String
        public var line2: String?
        public var state: String?

        public init(city: String, country: String, line1: String, postalCode: String, line2: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.postalCode = postalCode
            self.line2 = line2
            self.state = state
        }
    }
}

extension StripeContracts5.Issuing.Cards.Request.Update.Shipping {
    @Form(keys: .snake)
    public struct AddressValidation: Hashable, Sendable, Form.Coded {
        public var mode: StripeContracts5.Issuing.Cards.Request.Update.Shipping.AddressValidation.Mode

        public init(mode: StripeContracts5.Issuing.Cards.Request.Update.Shipping.AddressValidation.Mode) {
            self.mode = mode
        }
    }
}

extension StripeContracts5.Issuing.Cards.Request.Update.Shipping {
    @Form(keys: .snake)
    public struct Customs: Hashable, Sendable, Form.Coded {
        public var eoriNumber: String?

        public init(eoriNumber: String? = nil) {
            self.eoriNumber = eoriNumber
        }
    }
}

extension StripeContracts5.Issuing.Cards.Request.Update.Shipping {
    public enum Service: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case express
        case priority
        case standard
    }
}

extension StripeContracts5.Issuing.Cards.Request.Update.Shipping {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bulk
        case individual
    }
}

extension StripeContracts5.Issuing.Cards.Request.Update.SpendingControls.AllowedCardPresences {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Cards.Request.Update.SpendingControls.AllowedCategories {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Cards.Request.Update.SpendingControls.BlockedCardPresences {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Cards.Request.Update.SpendingControls.BlockedCategories {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Cards.Request.Update.SpendingControls.SpendingLimits.Categories {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Cards.Request.Update.SpendingControls.SpendingLimits.Interval {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Cards.Request.Update.SpendingControls.SpendingLimits {
    public enum Categories: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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
        case miscellaneous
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

extension StripeContracts5.Issuing.Cards.Request.Update.SpendingControls.SpendingLimits {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case allTime = "all_time"
        case daily
        case monthly
        case perAuthorization = "per_authorization"
        case weekly
        case yearly
    }
}

extension StripeContracts5.Issuing.Cards.Request.Update.SpendingControls {
    public enum AllowedCardPresences: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notPresent = "not_present"
        case present
    }
}

extension StripeContracts5.Issuing.Cards.Request.Update.SpendingControls {
    public enum AllowedCategories: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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
        case miscellaneous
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

extension StripeContracts5.Issuing.Cards.Request.Update.SpendingControls {
    public enum BlockedCardPresences: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notPresent = "not_present"
        case present
    }
}

extension StripeContracts5.Issuing.Cards.Request.Update.SpendingControls {
    public enum BlockedCategories: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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
        case miscellaneous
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

extension StripeContracts5.Issuing.Cards.Request.Update.SpendingControls {
    @Form(keys: .snake)
    public struct SpendingLimits: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var interval: StripeContracts5.Issuing.Cards.Request.Update.SpendingControls.SpendingLimits.Interval
        public var categories: [StripeContracts5.Issuing.Cards.Request.Update.SpendingControls.SpendingLimits.Categories]?

        public init(
            amount: Int64,
            interval: StripeContracts5.Issuing.Cards.Request.Update.SpendingControls.SpendingLimits.Interval,
            categories: [StripeContracts5.Issuing.Cards.Request.Update.SpendingControls.SpendingLimits.Categories]? = nil
        ) {
            self.amount = amount
            self.interval = interval
            self.categories = categories
        }
    }
}

extension StripeContracts5.Issuing.Cards.Request.Update.Status {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Cards.Request.Update {
    public enum CancellationReason: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case lost
        case stolen
    }
}

extension StripeContracts5.Issuing.Cards.Request.Update {
    @Form(keys: .snake)
    public struct Pin: Hashable, Sendable, Form.Coded {
        public var encryptedNumber: String?

        public init(encryptedNumber: String? = nil) {
            self.encryptedNumber = encryptedNumber
        }
    }
}

extension StripeContracts5.Issuing.Cards.Request.Update {
    @Form(keys: .snake)
    public struct Shipping: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts5.Issuing.Cards.Request.Update.Shipping.Address
        public var name: String
        public var addressValidation: StripeContracts5.Issuing.Cards.Request.Update.Shipping.AddressValidation?
        public var businessName: String?
        public var customs: StripeContracts5.Issuing.Cards.Request.Update.Shipping.Customs?
        public var phoneNumber: String?
        public var requireSignature: Bool?
        public var service: StripeContracts5.Issuing.Cards.Request.Update.Shipping.Service?
        public var type: StripeContracts5.Issuing.Cards.Request.Update.Shipping.TypeValue?

        public init(
            address: StripeContracts5.Issuing.Cards.Request.Update.Shipping.Address,
            name: String,
            addressValidation: StripeContracts5.Issuing.Cards.Request.Update.Shipping.AddressValidation? = nil,
            businessName: String? = nil,
            customs: StripeContracts5.Issuing.Cards.Request.Update.Shipping.Customs? = nil,
            phoneNumber: String? = nil,
            requireSignature: Bool? = nil,
            service: StripeContracts5.Issuing.Cards.Request.Update.Shipping.Service? = nil,
            type: StripeContracts5.Issuing.Cards.Request.Update.Shipping.TypeValue? = nil
        ) {
            self.address = address
            self.name = name
            self.addressValidation = addressValidation
            self.businessName = businessName
            self.customs = customs
            self.phoneNumber = phoneNumber
            self.requireSignature = requireSignature
            self.service = service
            self.type = type
        }
    }
}

extension StripeContracts5.Issuing.Cards.Request.Update {
    @Form(keys: .snake)
    public struct SpendingControls: Hashable, Sendable, Form.Coded {
        public var allowedCardPresences: [StripeContracts5.Issuing.Cards.Request.Update.SpendingControls.AllowedCardPresences]?
        public var allowedCategories: [StripeContracts5.Issuing.Cards.Request.Update.SpendingControls.AllowedCategories]?
        public var allowedMerchantCountries: [String]?
        public var blockedCardPresences: [StripeContracts5.Issuing.Cards.Request.Update.SpendingControls.BlockedCardPresences]?
        public var blockedCategories: [StripeContracts5.Issuing.Cards.Request.Update.SpendingControls.BlockedCategories]?
        public var blockedMerchantCountries: [String]?
        public var spendingLimits: [StripeContracts5.Issuing.Cards.Request.Update.SpendingControls.SpendingLimits]?

        public init(
            allowedCardPresences: [StripeContracts5.Issuing.Cards.Request.Update.SpendingControls.AllowedCardPresences]? = nil,
            allowedCategories: [StripeContracts5.Issuing.Cards.Request.Update.SpendingControls.AllowedCategories]? = nil,
            allowedMerchantCountries: [String]? = nil,
            blockedCardPresences: [StripeContracts5.Issuing.Cards.Request.Update.SpendingControls.BlockedCardPresences]? = nil,
            blockedCategories: [StripeContracts5.Issuing.Cards.Request.Update.SpendingControls.BlockedCategories]? = nil,
            blockedMerchantCountries: [String]? = nil,
            spendingLimits: [StripeContracts5.Issuing.Cards.Request.Update.SpendingControls.SpendingLimits]? = nil
        ) {
            self.allowedCardPresences = allowedCardPresences
            self.allowedCategories = allowedCategories
            self.allowedMerchantCountries = allowedMerchantCountries
            self.blockedCardPresences = blockedCardPresences
            self.blockedCategories = blockedCategories
            self.blockedMerchantCountries = blockedMerchantCountries
            self.spendingLimits = spendingLimits
        }
    }
}

extension StripeContracts5.Issuing.Cards.Request.Update {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case canceled
        case inactive
    }
}
