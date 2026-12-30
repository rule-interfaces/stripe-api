public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingCardholderAuthorizationControls: Hashable, Sendable, JSON.Coded {
        public var allowedCardPresences: [Stripe.IssuingCardholderAuthorizationControls.AllowedCardPresences]?
        public var allowedCategories: [Stripe.IssuingCardholderAuthorizationControls.AllowedCategories]?
        public var allowedMerchantCountries: [String]?
        public var blockedCardPresences: [Stripe.IssuingCardholderAuthorizationControls.BlockedCardPresences]?
        public var blockedCategories: [Stripe.IssuingCardholderAuthorizationControls.BlockedCategories]?
        public var blockedMerchantCountries: [String]?
        public var spendingLimits: [Stripe.IssuingCardholderSpendingLimit]?
        public var spendingLimitsCurrency: Coder::Coder.Text<ISO.`4217`.Code>?

        public init(
            allowedCardPresences: [Stripe.IssuingCardholderAuthorizationControls.AllowedCardPresences]? = nil,
            allowedCategories: [Stripe.IssuingCardholderAuthorizationControls.AllowedCategories]? = nil,
            allowedMerchantCountries: [String]? = nil,
            blockedCardPresences: [Stripe.IssuingCardholderAuthorizationControls.BlockedCardPresences]? = nil,
            blockedCategories: [Stripe.IssuingCardholderAuthorizationControls.BlockedCategories]? = nil,
            blockedMerchantCountries: [String]? = nil,
            spendingLimits: [Stripe.IssuingCardholderSpendingLimit]? = nil,
            spendingLimitsCurrency: Coder::Coder.Text<ISO.`4217`.Code>? = nil
        ) {
            self.allowedCardPresences = allowedCardPresences
            self.allowedCategories = allowedCategories
            self.allowedMerchantCountries = allowedMerchantCountries
            self.blockedCardPresences = blockedCardPresences
            self.blockedCategories = blockedCategories
            self.blockedMerchantCountries = blockedMerchantCountries
            self.spendingLimits = spendingLimits
            self.spendingLimitsCurrency = spendingLimitsCurrency
        }
    }
}

extension Stripe.IssuingCardholderAuthorizationControls.AllowedCardPresences {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_present": .notPresent
            case "present": .present
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notPresent: "not_present"
        case .present: "present"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingCardholderAuthorizationControls.AllowedCategories {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ac_refrigeration_repair": .acRefrigerationRepair
            case "accounting_bookkeeping_services": .accountingBookkeepingServices
            case "advertising_services": .advertisingServices
            case "agricultural_cooperative": .agriculturalCooperative
            case "airlines_air_carriers": .airlinesAirCarriers
            case "airports_flying_fields": .airportsFlyingFields
            case "ambulance_services": .ambulanceServices
            case "amusement_parks_carnivals": .amusementParksCarnivals
            case "antique_reproductions": .antiqueReproductions
            case "antique_shops": .antiqueShops
            case "aquariums": .aquariums
            case "architectural_surveying_services": .architecturalSurveyingServices
            case "art_dealers_and_galleries": .artDealersAndGalleries
            case "artists_supply_and_craft_shops": .artistsSupplyAndCraftShops
            case "auto_and_home_supply_stores": .autoAndHomeSupplyStores
            case "auto_body_repair_shops": .autoBodyRepairShops
            case "auto_paint_shops": .autoPaintShops
            case "auto_service_shops": .autoServiceShops
            case "automated_cash_disburse": .automatedCashDisburse
            case "automated_fuel_dispensers": .automatedFuelDispensers
            case "automobile_associations": .automobileAssociations
            case "automotive_parts_and_accessories_stores": .automotivePartsAndAccessoriesStores
            case "automotive_tire_stores": .automotiveTireStores
            case "bail_and_bond_payments": .bailAndBondPayments
            case "bakeries": .bakeries
            case "bands_orchestras": .bandsOrchestras
            case "barber_and_beauty_shops": .barberAndBeautyShops
            case "betting_casino_gambling": .bettingCasinoGambling
            case "bicycle_shops": .bicycleShops
            case "billiard_pool_establishments": .billiardPoolEstablishments
            case "boat_dealers": .boatDealers
            case "boat_rentals_and_leases": .boatRentalsAndLeases
            case "book_stores": .bookStores
            case "books_periodicals_and_newspapers": .booksPeriodicalsAndNewspapers
            case "bowling_alleys": .bowlingAlleys
            case "bus_lines": .busLines
            case "business_secretarial_schools": .businessSecretarialSchools
            case "buying_shopping_services": .buyingShoppingServices
            case "cable_satellite_and_other_pay_television_and_radio": .cableSatelliteAndOtherPayTelevisionAndRadio
            case "camera_and_photographic_supply_stores": .cameraAndPhotographicSupplyStores
            case "candy_nut_and_confectionery_stores": .candyNutAndConfectioneryStores
            case "car_and_truck_dealers_new_used": .carAndTruckDealersNewUsed
            case "car_and_truck_dealers_used_only": .carAndTruckDealersUsedOnly
            case "car_rental_agencies": .carRentalAgencies
            case "car_washes": .carWashes
            case "carpentry_services": .carpentryServices
            case "carpet_upholstery_cleaning": .carpetUpholsteryCleaning
            case "caterers": .caterers
            case "charitable_and_social_service_organizations_fundraising": .charitableAndSocialServiceOrganizationsFundraising
            case "chemicals_and_allied_products": .chemicalsAndAlliedProducts
            case "child_care_services": .childCareServices
            case "childrens_and_infants_wear_stores": .childrensAndInfantsWearStores
            case "chiropodists_podiatrists": .chiropodistsPodiatrists
            case "chiropractors": .chiropractors
            case "cigar_stores_and_stands": .cigarStoresAndStands
            case "civic_social_fraternal_associations": .civicSocialFraternalAssociations
            case "cleaning_and_maintenance": .cleaningAndMaintenance
            case "clothing_rental": .clothingRental
            case "colleges_universities": .collegesUniversities
            case "commercial_equipment": .commercialEquipment
            case "commercial_footwear": .commercialFootwear
            case "commercial_photography_art_and_graphics": .commercialPhotographyArtAndGraphics
            case "commuter_transport_and_ferries": .commuterTransportAndFerries
            case "computer_network_services": .computerNetworkServices
            case "computer_programming": .computerProgramming
            case "computer_repair": .computerRepair
            case "computer_software_stores": .computerSoftwareStores
            case "computers_peripherals_and_software": .computersPeripheralsAndSoftware
            case "concrete_work_services": .concreteWorkServices
            case "construction_materials": .constructionMaterials
            case "consulting_public_relations": .consultingPublicRelations
            case "correspondence_schools": .correspondenceSchools
            case "cosmetic_stores": .cosmeticStores
            case "counseling_services": .counselingServices
            case "country_clubs": .countryClubs
            case "courier_services": .courierServices
            case "court_costs": .courtCosts
            case "credit_reporting_agencies": .creditReportingAgencies
            case "cruise_lines": .cruiseLines
            case "dairy_products_stores": .dairyProductsStores
            case "dance_hall_studios_schools": .danceHallStudiosSchools
            case "dating_escort_services": .datingEscortServices
            case "dentists_orthodontists": .dentistsOrthodontists
            case "department_stores": .departmentStores
            case "detective_agencies": .detectiveAgencies
            case "digital_goods_applications": .digitalGoodsApplications
            case "digital_goods_games": .digitalGoodsGames
            case "digital_goods_large_volume": .digitalGoodsLargeVolume
            case "digital_goods_media": .digitalGoodsMedia
            case "direct_marketing_catalog_merchant": .directMarketingCatalogMerchant
            case "direct_marketing_combination_catalog_and_retail_merchant": .directMarketingCombinationCatalogAndRetailMerchant
            case "direct_marketing_inbound_telemarketing": .directMarketingInboundTelemarketing
            case "direct_marketing_insurance_services": .directMarketingInsuranceServices
            case "direct_marketing_other": .directMarketingOther
            case "direct_marketing_outbound_telemarketing": .directMarketingOutboundTelemarketing
            case "direct_marketing_subscription": .directMarketingSubscription
            case "direct_marketing_travel": .directMarketingTravel
            case "discount_stores": .discountStores
            case "doctors": .doctors
            case "door_to_door_sales": .doorToDoorSales
            case "drapery_window_covering_and_upholstery_stores": .draperyWindowCoveringAndUpholsteryStores
            case "drinking_places": .drinkingPlaces
            case "drug_stores_and_pharmacies": .drugStoresAndPharmacies
            case "drugs_drug_proprietaries_and_druggist_sundries": .drugsDrugProprietariesAndDruggistSundries
            case "dry_cleaners": .dryCleaners
            case "durable_goods": .durableGoods
            case "duty_free_stores": .dutyFreeStores
            case "eating_places_restaurants": .eatingPlacesRestaurants
            case "educational_services": .educationalServices
            case "electric_razor_stores": .electricRazorStores
            case "electric_vehicle_charging": .electricVehicleCharging
            case "electrical_parts_and_equipment": .electricalPartsAndEquipment
            case "electrical_services": .electricalServices
            case "electronics_repair_shops": .electronicsRepairShops
            case "electronics_stores": .electronicsStores
            case "elementary_secondary_schools": .elementarySecondarySchools
            case "emergency_services_gcas_visa_use_only": .emergencyServicesGcasVisaUseOnly
            case "employment_temp_agencies": .employmentTempAgencies
            case "equipment_rental": .equipmentRental
            case "exterminating_services": .exterminatingServices
            case "family_clothing_stores": .familyClothingStores
            case "fast_food_restaurants": .fastFoodRestaurants
            case "financial_institutions": .financialInstitutions
            case "fines_government_administrative_entities": .finesGovernmentAdministrativeEntities
            case "fireplace_fireplace_screens_and_accessories_stores": .fireplaceFireplaceScreensAndAccessoriesStores
            case "floor_covering_stores": .floorCoveringStores
            case "florists": .florists
            case "florists_supplies_nursery_stock_and_flowers": .floristsSuppliesNurseryStockAndFlowers
            case "freezer_and_locker_meat_provisioners": .freezerAndLockerMeatProvisioners
            case "fuel_dealers_non_automotive": .fuelDealersNonAutomotive
            case "funeral_services_crematories": .funeralServicesCrematories
            case "furniture_home_furnishings_and_equipment_stores_except_appliances": .furnitureHomeFurnishingsAndEquipmentStoresExceptAppliances
            case "furniture_repair_refinishing": .furnitureRepairRefinishing
            case "furriers_and_fur_shops": .furriersAndFurShops
            case "general_services": .generalServices
            case "gift_card_novelty_and_souvenir_shops": .giftCardNoveltyAndSouvenirShops
            case "glass_paint_and_wallpaper_stores": .glassPaintAndWallpaperStores
            case "glassware_crystal_stores": .glasswareCrystalStores
            case "golf_courses_public": .golfCoursesPublic
            case "government_licensed_horse_dog_racing_us_region_only": .governmentLicensedHorseDogRacingUsRegionOnly
            case "government_licensed_online_casions_online_gambling_us_region_only": .governmentLicensedOnlineCasionsOnlineGamblingUsRegionOnly
            case "government_owned_lotteries_non_us_region": .governmentOwnedLotteriesNonUsRegion
            case "government_owned_lotteries_us_region_only": .governmentOwnedLotteriesUsRegionOnly
            case "government_services": .governmentServices
            case "grocery_stores_supermarkets": .groceryStoresSupermarkets
            case "hardware_equipment_and_supplies": .hardwareEquipmentAndSupplies
            case "hardware_stores": .hardwareStores
            case "health_and_beauty_spas": .healthAndBeautySpas
            case "hearing_aids_sales_and_supplies": .hearingAidsSalesAndSupplies
            case "heating_plumbing_a_c": .heatingPlumbingAC
            case "hobby_toy_and_game_shops": .hobbyToyAndGameShops
            case "home_supply_warehouse_stores": .homeSupplyWarehouseStores
            case "hospitals": .hospitals
            case "hotels_motels_and_resorts": .hotelsMotelsAndResorts
            case "household_appliance_stores": .householdApplianceStores
            case "industrial_supplies": .industrialSupplies
            case "information_retrieval_services": .informationRetrievalServices
            case "insurance_default": .insuranceDefault
            case "insurance_underwriting_premiums": .insuranceUnderwritingPremiums
            case "intra_company_purchases": .intraCompanyPurchases
            case "jewelry_stores_watches_clocks_and_silverware_stores": .jewelryStoresWatchesClocksAndSilverwareStores
            case "landscaping_services": .landscapingServices
            case "laundries": .laundries
            case "laundry_cleaning_services": .laundryCleaningServices
            case "legal_services_attorneys": .legalServicesAttorneys
            case "luggage_and_leather_goods_stores": .luggageAndLeatherGoodsStores
            case "lumber_building_materials_stores": .lumberBuildingMaterialsStores
            case "manual_cash_disburse": .manualCashDisburse
            case "marinas_service_and_supplies": .marinasServiceAndSupplies
            case "marketplaces": .marketplaces
            case "masonry_stonework_and_plaster": .masonryStoneworkAndPlaster
            case "massage_parlors": .massageParlors
            case "medical_and_dental_labs": .medicalAndDentalLabs
            case "medical_dental_ophthalmic_and_hospital_equipment_and_supplies": .medicalDentalOphthalmicAndHospitalEquipmentAndSupplies
            case "medical_services": .medicalServices
            case "membership_organizations": .membershipOrganizations
            case "mens_and_boys_clothing_and_accessories_stores": .mensAndBoysClothingAndAccessoriesStores
            case "mens_womens_clothing_stores": .mensWomensClothingStores
            case "metal_service_centers": .metalServiceCenters
            case "miscellaneous": .miscellaneous
            case "miscellaneous_apparel_and_accessory_shops": .miscellaneousApparelAndAccessoryShops
            case "miscellaneous_auto_dealers": .miscellaneousAutoDealers
            case "miscellaneous_business_services": .miscellaneousBusinessServices
            case "miscellaneous_food_stores": .miscellaneousFoodStores
            case "miscellaneous_general_merchandise": .miscellaneousGeneralMerchandise
            case "miscellaneous_general_services": .miscellaneousGeneralServices
            case "miscellaneous_home_furnishing_specialty_stores": .miscellaneousHomeFurnishingSpecialtyStores
            case "miscellaneous_publishing_and_printing": .miscellaneousPublishingAndPrinting
            case "miscellaneous_recreation_services": .miscellaneousRecreationServices
            case "miscellaneous_repair_shops": .miscellaneousRepairShops
            case "miscellaneous_specialty_retail": .miscellaneousSpecialtyRetail
            case "mobile_home_dealers": .mobileHomeDealers
            case "motion_picture_theaters": .motionPictureTheaters
            case "motor_freight_carriers_and_trucking": .motorFreightCarriersAndTrucking
            case "motor_homes_dealers": .motorHomesDealers
            case "motor_vehicle_supplies_and_new_parts": .motorVehicleSuppliesAndNewParts
            case "motorcycle_shops_and_dealers": .motorcycleShopsAndDealers
            case "motorcycle_shops_dealers": .motorcycleShopsDealers
            case "music_stores_musical_instruments_pianos_and_sheet_music": .musicStoresMusicalInstrumentsPianosAndSheetMusic
            case "news_dealers_and_newsstands": .newsDealersAndNewsstands
            case "non_fi_money_orders": .nonFiMoneyOrders
            case "non_fi_stored_value_card_purchase_load": .nonFiStoredValueCardPurchaseLoad
            case "nondurable_goods": .nondurableGoods
            case "nurseries_lawn_and_garden_supply_stores": .nurseriesLawnAndGardenSupplyStores
            case "nursing_personal_care": .nursingPersonalCare
            case "office_and_commercial_furniture": .officeAndCommercialFurniture
            case "opticians_eyeglasses": .opticiansEyeglasses
            case "optometrists_ophthalmologist": .optometristsOphthalmologist
            case "orthopedic_goods_prosthetic_devices": .orthopedicGoodsProstheticDevices
            case "osteopaths": .osteopaths
            case "package_stores_beer_wine_and_liquor": .packageStoresBeerWineAndLiquor
            case "paints_varnishes_and_supplies": .paintsVarnishesAndSupplies
            case "parking_lots_garages": .parkingLotsGarages
            case "passenger_railways": .passengerRailways
            case "pawn_shops": .pawnShops
            case "pet_shops_pet_food_and_supplies": .petShopsPetFoodAndSupplies
            case "petroleum_and_petroleum_products": .petroleumAndPetroleumProducts
            case "photo_developing": .photoDeveloping
            case "photographic_photocopy_microfilm_equipment_and_supplies": .photographicPhotocopyMicrofilmEquipmentAndSupplies
            case "photographic_studios": .photographicStudios
            case "picture_video_production": .pictureVideoProduction
            case "piece_goods_notions_and_other_dry_goods": .pieceGoodsNotionsAndOtherDryGoods
            case "plumbing_heating_equipment_and_supplies": .plumbingHeatingEquipmentAndSupplies
            case "political_organizations": .politicalOrganizations
            case "postal_services_government_only": .postalServicesGovernmentOnly
            case "precious_stones_and_metals_watches_and_jewelry": .preciousStonesAndMetalsWatchesAndJewelry
            case "professional_services": .professionalServices
            case "public_warehousing_and_storage": .publicWarehousingAndStorage
            case "quick_copy_repro_and_blueprint": .quickCopyReproAndBlueprint
            case "railroads": .railroads
            case "real_estate_agents_and_managers_rentals": .realEstateAgentsAndManagersRentals
            case "record_stores": .recordStores
            case "recreational_vehicle_rentals": .recreationalVehicleRentals
            case "religious_goods_stores": .religiousGoodsStores
            case "religious_organizations": .religiousOrganizations
            case "roofing_siding_sheet_metal": .roofingSidingSheetMetal
            case "secretarial_support_services": .secretarialSupportServices
            case "security_brokers_dealers": .securityBrokersDealers
            case "service_stations": .serviceStations
            case "sewing_needlework_fabric_and_piece_goods_stores": .sewingNeedleworkFabricAndPieceGoodsStores
            case "shoe_repair_hat_cleaning": .shoeRepairHatCleaning
            case "shoe_stores": .shoeStores
            case "small_appliance_repair": .smallApplianceRepair
            case "snowmobile_dealers": .snowmobileDealers
            case "special_trade_services": .specialTradeServices
            case "specialty_cleaning": .specialtyCleaning
            case "sporting_goods_stores": .sportingGoodsStores
            case "sporting_recreation_camps": .sportingRecreationCamps
            case "sports_and_riding_apparel_stores": .sportsAndRidingApparelStores
            case "sports_clubs_fields": .sportsClubsFields
            case "stamp_and_coin_stores": .stampAndCoinStores
            case "stationary_office_supplies_printing_and_writing_paper": .stationaryOfficeSuppliesPrintingAndWritingPaper
            case "stationery_stores_office_and_school_supply_stores": .stationeryStoresOfficeAndSchoolSupplyStores
            case "swimming_pools_sales": .swimmingPoolsSales
            case "t_ui_travel_germany": .tUiTravelGermany
            case "tailors_alterations": .tailorsAlterations
            case "tax_payments_government_agencies": .taxPaymentsGovernmentAgencies
            case "tax_preparation_services": .taxPreparationServices
            case "taxicabs_limousines": .taxicabsLimousines
            case "telecommunication_equipment_and_telephone_sales": .telecommunicationEquipmentAndTelephoneSales
            case "telecommunication_services": .telecommunicationServices
            case "telegraph_services": .telegraphServices
            case "tent_and_awning_shops": .tentAndAwningShops
            case "testing_laboratories": .testingLaboratories
            case "theatrical_ticket_agencies": .theatricalTicketAgencies
            case "timeshares": .timeshares
            case "tire_retreading_and_repair": .tireRetreadingAndRepair
            case "tolls_bridge_fees": .tollsBridgeFees
            case "tourist_attractions_and_exhibits": .touristAttractionsAndExhibits
            case "towing_services": .towingServices
            case "trailer_parks_campgrounds": .trailerParksCampgrounds
            case "transportation_services": .transportationServices
            case "travel_agencies_tour_operators": .travelAgenciesTourOperators
            case "truck_stop_iteration": .truckStopIteration
            case "truck_utility_trailer_rentals": .truckUtilityTrailerRentals
            case "typesetting_plate_making_and_related_services": .typesettingPlateMakingAndRelatedServices
            case "typewriter_stores": .typewriterStores
            case "u_s_federal_government_agencies_or_departments": .uSFederalGovernmentAgenciesOrDepartments
            case "uniforms_commercial_clothing": .uniformsCommercialClothing
            case "used_merchandise_and_secondhand_stores": .usedMerchandiseAndSecondhandStores
            case "utilities": .utilities
            case "variety_stores": .varietyStores
            case "veterinary_services": .veterinaryServices
            case "video_amusement_game_supplies": .videoAmusementGameSupplies
            case "video_game_arcades": .videoGameArcades
            case "video_tape_rental_stores": .videoTapeRentalStores
            case "vocational_trade_schools": .vocationalTradeSchools
            case "watch_jewelry_repair": .watchJewelryRepair
            case "welding_repair": .weldingRepair
            case "wholesale_clubs": .wholesaleClubs
            case "wig_and_toupee_stores": .wigAndToupeeStores
            case "wires_money_orders": .wiresMoneyOrders
            case "womens_accessory_and_specialty_shops": .womensAccessoryAndSpecialtyShops
            case "womens_ready_to_wear_stores": .womensReadyToWearStores
            case "wrecking_and_salvage_yards": .wreckingAndSalvageYards
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .acRefrigerationRepair: "ac_refrigeration_repair"
        case .accountingBookkeepingServices: "accounting_bookkeeping_services"
        case .advertisingServices: "advertising_services"
        case .agriculturalCooperative: "agricultural_cooperative"
        case .airlinesAirCarriers: "airlines_air_carriers"
        case .airportsFlyingFields: "airports_flying_fields"
        case .ambulanceServices: "ambulance_services"
        case .amusementParksCarnivals: "amusement_parks_carnivals"
        case .antiqueReproductions: "antique_reproductions"
        case .antiqueShops: "antique_shops"
        case .aquariums: "aquariums"
        case .architecturalSurveyingServices: "architectural_surveying_services"
        case .artDealersAndGalleries: "art_dealers_and_galleries"
        case .artistsSupplyAndCraftShops: "artists_supply_and_craft_shops"
        case .autoAndHomeSupplyStores: "auto_and_home_supply_stores"
        case .autoBodyRepairShops: "auto_body_repair_shops"
        case .autoPaintShops: "auto_paint_shops"
        case .autoServiceShops: "auto_service_shops"
        case .automatedCashDisburse: "automated_cash_disburse"
        case .automatedFuelDispensers: "automated_fuel_dispensers"
        case .automobileAssociations: "automobile_associations"
        case .automotivePartsAndAccessoriesStores: "automotive_parts_and_accessories_stores"
        case .automotiveTireStores: "automotive_tire_stores"
        case .bailAndBondPayments: "bail_and_bond_payments"
        case .bakeries: "bakeries"
        case .bandsOrchestras: "bands_orchestras"
        case .barberAndBeautyShops: "barber_and_beauty_shops"
        case .bettingCasinoGambling: "betting_casino_gambling"
        case .bicycleShops: "bicycle_shops"
        case .billiardPoolEstablishments: "billiard_pool_establishments"
        case .boatDealers: "boat_dealers"
        case .boatRentalsAndLeases: "boat_rentals_and_leases"
        case .bookStores: "book_stores"
        case .booksPeriodicalsAndNewspapers: "books_periodicals_and_newspapers"
        case .bowlingAlleys: "bowling_alleys"
        case .busLines: "bus_lines"
        case .businessSecretarialSchools: "business_secretarial_schools"
        case .buyingShoppingServices: "buying_shopping_services"
        case .cableSatelliteAndOtherPayTelevisionAndRadio: "cable_satellite_and_other_pay_television_and_radio"
        case .cameraAndPhotographicSupplyStores: "camera_and_photographic_supply_stores"
        case .candyNutAndConfectioneryStores: "candy_nut_and_confectionery_stores"
        case .carAndTruckDealersNewUsed: "car_and_truck_dealers_new_used"
        case .carAndTruckDealersUsedOnly: "car_and_truck_dealers_used_only"
        case .carRentalAgencies: "car_rental_agencies"
        case .carWashes: "car_washes"
        case .carpentryServices: "carpentry_services"
        case .carpetUpholsteryCleaning: "carpet_upholstery_cleaning"
        case .caterers: "caterers"
        case .charitableAndSocialServiceOrganizationsFundraising: "charitable_and_social_service_organizations_fundraising"
        case .chemicalsAndAlliedProducts: "chemicals_and_allied_products"
        case .childCareServices: "child_care_services"
        case .childrensAndInfantsWearStores: "childrens_and_infants_wear_stores"
        case .chiropodistsPodiatrists: "chiropodists_podiatrists"
        case .chiropractors: "chiropractors"
        case .cigarStoresAndStands: "cigar_stores_and_stands"
        case .civicSocialFraternalAssociations: "civic_social_fraternal_associations"
        case .cleaningAndMaintenance: "cleaning_and_maintenance"
        case .clothingRental: "clothing_rental"
        case .collegesUniversities: "colleges_universities"
        case .commercialEquipment: "commercial_equipment"
        case .commercialFootwear: "commercial_footwear"
        case .commercialPhotographyArtAndGraphics: "commercial_photography_art_and_graphics"
        case .commuterTransportAndFerries: "commuter_transport_and_ferries"
        case .computerNetworkServices: "computer_network_services"
        case .computerProgramming: "computer_programming"
        case .computerRepair: "computer_repair"
        case .computerSoftwareStores: "computer_software_stores"
        case .computersPeripheralsAndSoftware: "computers_peripherals_and_software"
        case .concreteWorkServices: "concrete_work_services"
        case .constructionMaterials: "construction_materials"
        case .consultingPublicRelations: "consulting_public_relations"
        case .correspondenceSchools: "correspondence_schools"
        case .cosmeticStores: "cosmetic_stores"
        case .counselingServices: "counseling_services"
        case .countryClubs: "country_clubs"
        case .courierServices: "courier_services"
        case .courtCosts: "court_costs"
        case .creditReportingAgencies: "credit_reporting_agencies"
        case .cruiseLines: "cruise_lines"
        case .dairyProductsStores: "dairy_products_stores"
        case .danceHallStudiosSchools: "dance_hall_studios_schools"
        case .datingEscortServices: "dating_escort_services"
        case .dentistsOrthodontists: "dentists_orthodontists"
        case .departmentStores: "department_stores"
        case .detectiveAgencies: "detective_agencies"
        case .digitalGoodsApplications: "digital_goods_applications"
        case .digitalGoodsGames: "digital_goods_games"
        case .digitalGoodsLargeVolume: "digital_goods_large_volume"
        case .digitalGoodsMedia: "digital_goods_media"
        case .directMarketingCatalogMerchant: "direct_marketing_catalog_merchant"
        case .directMarketingCombinationCatalogAndRetailMerchant: "direct_marketing_combination_catalog_and_retail_merchant"
        case .directMarketingInboundTelemarketing: "direct_marketing_inbound_telemarketing"
        case .directMarketingInsuranceServices: "direct_marketing_insurance_services"
        case .directMarketingOther: "direct_marketing_other"
        case .directMarketingOutboundTelemarketing: "direct_marketing_outbound_telemarketing"
        case .directMarketingSubscription: "direct_marketing_subscription"
        case .directMarketingTravel: "direct_marketing_travel"
        case .discountStores: "discount_stores"
        case .doctors: "doctors"
        case .doorToDoorSales: "door_to_door_sales"
        case .draperyWindowCoveringAndUpholsteryStores: "drapery_window_covering_and_upholstery_stores"
        case .drinkingPlaces: "drinking_places"
        case .drugStoresAndPharmacies: "drug_stores_and_pharmacies"
        case .drugsDrugProprietariesAndDruggistSundries: "drugs_drug_proprietaries_and_druggist_sundries"
        case .dryCleaners: "dry_cleaners"
        case .durableGoods: "durable_goods"
        case .dutyFreeStores: "duty_free_stores"
        case .eatingPlacesRestaurants: "eating_places_restaurants"
        case .educationalServices: "educational_services"
        case .electricRazorStores: "electric_razor_stores"
        case .electricVehicleCharging: "electric_vehicle_charging"
        case .electricalPartsAndEquipment: "electrical_parts_and_equipment"
        case .electricalServices: "electrical_services"
        case .electronicsRepairShops: "electronics_repair_shops"
        case .electronicsStores: "electronics_stores"
        case .elementarySecondarySchools: "elementary_secondary_schools"
        case .emergencyServicesGcasVisaUseOnly: "emergency_services_gcas_visa_use_only"
        case .employmentTempAgencies: "employment_temp_agencies"
        case .equipmentRental: "equipment_rental"
        case .exterminatingServices: "exterminating_services"
        case .familyClothingStores: "family_clothing_stores"
        case .fastFoodRestaurants: "fast_food_restaurants"
        case .financialInstitutions: "financial_institutions"
        case .finesGovernmentAdministrativeEntities: "fines_government_administrative_entities"
        case .fireplaceFireplaceScreensAndAccessoriesStores: "fireplace_fireplace_screens_and_accessories_stores"
        case .floorCoveringStores: "floor_covering_stores"
        case .florists: "florists"
        case .floristsSuppliesNurseryStockAndFlowers: "florists_supplies_nursery_stock_and_flowers"
        case .freezerAndLockerMeatProvisioners: "freezer_and_locker_meat_provisioners"
        case .fuelDealersNonAutomotive: "fuel_dealers_non_automotive"
        case .funeralServicesCrematories: "funeral_services_crematories"
        case .furnitureHomeFurnishingsAndEquipmentStoresExceptAppliances: "furniture_home_furnishings_and_equipment_stores_except_appliances"
        case .furnitureRepairRefinishing: "furniture_repair_refinishing"
        case .furriersAndFurShops: "furriers_and_fur_shops"
        case .generalServices: "general_services"
        case .giftCardNoveltyAndSouvenirShops: "gift_card_novelty_and_souvenir_shops"
        case .glassPaintAndWallpaperStores: "glass_paint_and_wallpaper_stores"
        case .glasswareCrystalStores: "glassware_crystal_stores"
        case .golfCoursesPublic: "golf_courses_public"
        case .governmentLicensedHorseDogRacingUsRegionOnly: "government_licensed_horse_dog_racing_us_region_only"
        case .governmentLicensedOnlineCasionsOnlineGamblingUsRegionOnly: "government_licensed_online_casions_online_gambling_us_region_only"
        case .governmentOwnedLotteriesNonUsRegion: "government_owned_lotteries_non_us_region"
        case .governmentOwnedLotteriesUsRegionOnly: "government_owned_lotteries_us_region_only"
        case .governmentServices: "government_services"
        case .groceryStoresSupermarkets: "grocery_stores_supermarkets"
        case .hardwareEquipmentAndSupplies: "hardware_equipment_and_supplies"
        case .hardwareStores: "hardware_stores"
        case .healthAndBeautySpas: "health_and_beauty_spas"
        case .hearingAidsSalesAndSupplies: "hearing_aids_sales_and_supplies"
        case .heatingPlumbingAC: "heating_plumbing_a_c"
        case .hobbyToyAndGameShops: "hobby_toy_and_game_shops"
        case .homeSupplyWarehouseStores: "home_supply_warehouse_stores"
        case .hospitals: "hospitals"
        case .hotelsMotelsAndResorts: "hotels_motels_and_resorts"
        case .householdApplianceStores: "household_appliance_stores"
        case .industrialSupplies: "industrial_supplies"
        case .informationRetrievalServices: "information_retrieval_services"
        case .insuranceDefault: "insurance_default"
        case .insuranceUnderwritingPremiums: "insurance_underwriting_premiums"
        case .intraCompanyPurchases: "intra_company_purchases"
        case .jewelryStoresWatchesClocksAndSilverwareStores: "jewelry_stores_watches_clocks_and_silverware_stores"
        case .landscapingServices: "landscaping_services"
        case .laundries: "laundries"
        case .laundryCleaningServices: "laundry_cleaning_services"
        case .legalServicesAttorneys: "legal_services_attorneys"
        case .luggageAndLeatherGoodsStores: "luggage_and_leather_goods_stores"
        case .lumberBuildingMaterialsStores: "lumber_building_materials_stores"
        case .manualCashDisburse: "manual_cash_disburse"
        case .marinasServiceAndSupplies: "marinas_service_and_supplies"
        case .marketplaces: "marketplaces"
        case .masonryStoneworkAndPlaster: "masonry_stonework_and_plaster"
        case .massageParlors: "massage_parlors"
        case .medicalAndDentalLabs: "medical_and_dental_labs"
        case .medicalDentalOphthalmicAndHospitalEquipmentAndSupplies: "medical_dental_ophthalmic_and_hospital_equipment_and_supplies"
        case .medicalServices: "medical_services"
        case .membershipOrganizations: "membership_organizations"
        case .mensAndBoysClothingAndAccessoriesStores: "mens_and_boys_clothing_and_accessories_stores"
        case .mensWomensClothingStores: "mens_womens_clothing_stores"
        case .metalServiceCenters: "metal_service_centers"
        case .miscellaneous: "miscellaneous"
        case .miscellaneousApparelAndAccessoryShops: "miscellaneous_apparel_and_accessory_shops"
        case .miscellaneousAutoDealers: "miscellaneous_auto_dealers"
        case .miscellaneousBusinessServices: "miscellaneous_business_services"
        case .miscellaneousFoodStores: "miscellaneous_food_stores"
        case .miscellaneousGeneralMerchandise: "miscellaneous_general_merchandise"
        case .miscellaneousGeneralServices: "miscellaneous_general_services"
        case .miscellaneousHomeFurnishingSpecialtyStores: "miscellaneous_home_furnishing_specialty_stores"
        case .miscellaneousPublishingAndPrinting: "miscellaneous_publishing_and_printing"
        case .miscellaneousRecreationServices: "miscellaneous_recreation_services"
        case .miscellaneousRepairShops: "miscellaneous_repair_shops"
        case .miscellaneousSpecialtyRetail: "miscellaneous_specialty_retail"
        case .mobileHomeDealers: "mobile_home_dealers"
        case .motionPictureTheaters: "motion_picture_theaters"
        case .motorFreightCarriersAndTrucking: "motor_freight_carriers_and_trucking"
        case .motorHomesDealers: "motor_homes_dealers"
        case .motorVehicleSuppliesAndNewParts: "motor_vehicle_supplies_and_new_parts"
        case .motorcycleShopsAndDealers: "motorcycle_shops_and_dealers"
        case .motorcycleShopsDealers: "motorcycle_shops_dealers"
        case .musicStoresMusicalInstrumentsPianosAndSheetMusic: "music_stores_musical_instruments_pianos_and_sheet_music"
        case .newsDealersAndNewsstands: "news_dealers_and_newsstands"
        case .nonFiMoneyOrders: "non_fi_money_orders"
        case .nonFiStoredValueCardPurchaseLoad: "non_fi_stored_value_card_purchase_load"
        case .nondurableGoods: "nondurable_goods"
        case .nurseriesLawnAndGardenSupplyStores: "nurseries_lawn_and_garden_supply_stores"
        case .nursingPersonalCare: "nursing_personal_care"
        case .officeAndCommercialFurniture: "office_and_commercial_furniture"
        case .opticiansEyeglasses: "opticians_eyeglasses"
        case .optometristsOphthalmologist: "optometrists_ophthalmologist"
        case .orthopedicGoodsProstheticDevices: "orthopedic_goods_prosthetic_devices"
        case .osteopaths: "osteopaths"
        case .packageStoresBeerWineAndLiquor: "package_stores_beer_wine_and_liquor"
        case .paintsVarnishesAndSupplies: "paints_varnishes_and_supplies"
        case .parkingLotsGarages: "parking_lots_garages"
        case .passengerRailways: "passenger_railways"
        case .pawnShops: "pawn_shops"
        case .petShopsPetFoodAndSupplies: "pet_shops_pet_food_and_supplies"
        case .petroleumAndPetroleumProducts: "petroleum_and_petroleum_products"
        case .photoDeveloping: "photo_developing"
        case .photographicPhotocopyMicrofilmEquipmentAndSupplies: "photographic_photocopy_microfilm_equipment_and_supplies"
        case .photographicStudios: "photographic_studios"
        case .pictureVideoProduction: "picture_video_production"
        case .pieceGoodsNotionsAndOtherDryGoods: "piece_goods_notions_and_other_dry_goods"
        case .plumbingHeatingEquipmentAndSupplies: "plumbing_heating_equipment_and_supplies"
        case .politicalOrganizations: "political_organizations"
        case .postalServicesGovernmentOnly: "postal_services_government_only"
        case .preciousStonesAndMetalsWatchesAndJewelry: "precious_stones_and_metals_watches_and_jewelry"
        case .professionalServices: "professional_services"
        case .publicWarehousingAndStorage: "public_warehousing_and_storage"
        case .quickCopyReproAndBlueprint: "quick_copy_repro_and_blueprint"
        case .railroads: "railroads"
        case .realEstateAgentsAndManagersRentals: "real_estate_agents_and_managers_rentals"
        case .recordStores: "record_stores"
        case .recreationalVehicleRentals: "recreational_vehicle_rentals"
        case .religiousGoodsStores: "religious_goods_stores"
        case .religiousOrganizations: "religious_organizations"
        case .roofingSidingSheetMetal: "roofing_siding_sheet_metal"
        case .secretarialSupportServices: "secretarial_support_services"
        case .securityBrokersDealers: "security_brokers_dealers"
        case .serviceStations: "service_stations"
        case .sewingNeedleworkFabricAndPieceGoodsStores: "sewing_needlework_fabric_and_piece_goods_stores"
        case .shoeRepairHatCleaning: "shoe_repair_hat_cleaning"
        case .shoeStores: "shoe_stores"
        case .smallApplianceRepair: "small_appliance_repair"
        case .snowmobileDealers: "snowmobile_dealers"
        case .specialTradeServices: "special_trade_services"
        case .specialtyCleaning: "specialty_cleaning"
        case .sportingGoodsStores: "sporting_goods_stores"
        case .sportingRecreationCamps: "sporting_recreation_camps"
        case .sportsAndRidingApparelStores: "sports_and_riding_apparel_stores"
        case .sportsClubsFields: "sports_clubs_fields"
        case .stampAndCoinStores: "stamp_and_coin_stores"
        case .stationaryOfficeSuppliesPrintingAndWritingPaper: "stationary_office_supplies_printing_and_writing_paper"
        case .stationeryStoresOfficeAndSchoolSupplyStores: "stationery_stores_office_and_school_supply_stores"
        case .swimmingPoolsSales: "swimming_pools_sales"
        case .tUiTravelGermany: "t_ui_travel_germany"
        case .tailorsAlterations: "tailors_alterations"
        case .taxPaymentsGovernmentAgencies: "tax_payments_government_agencies"
        case .taxPreparationServices: "tax_preparation_services"
        case .taxicabsLimousines: "taxicabs_limousines"
        case .telecommunicationEquipmentAndTelephoneSales: "telecommunication_equipment_and_telephone_sales"
        case .telecommunicationServices: "telecommunication_services"
        case .telegraphServices: "telegraph_services"
        case .tentAndAwningShops: "tent_and_awning_shops"
        case .testingLaboratories: "testing_laboratories"
        case .theatricalTicketAgencies: "theatrical_ticket_agencies"
        case .timeshares: "timeshares"
        case .tireRetreadingAndRepair: "tire_retreading_and_repair"
        case .tollsBridgeFees: "tolls_bridge_fees"
        case .touristAttractionsAndExhibits: "tourist_attractions_and_exhibits"
        case .towingServices: "towing_services"
        case .trailerParksCampgrounds: "trailer_parks_campgrounds"
        case .transportationServices: "transportation_services"
        case .travelAgenciesTourOperators: "travel_agencies_tour_operators"
        case .truckStopIteration: "truck_stop_iteration"
        case .truckUtilityTrailerRentals: "truck_utility_trailer_rentals"
        case .typesettingPlateMakingAndRelatedServices: "typesetting_plate_making_and_related_services"
        case .typewriterStores: "typewriter_stores"
        case .uSFederalGovernmentAgenciesOrDepartments: "u_s_federal_government_agencies_or_departments"
        case .uniformsCommercialClothing: "uniforms_commercial_clothing"
        case .usedMerchandiseAndSecondhandStores: "used_merchandise_and_secondhand_stores"
        case .utilities: "utilities"
        case .varietyStores: "variety_stores"
        case .veterinaryServices: "veterinary_services"
        case .videoAmusementGameSupplies: "video_amusement_game_supplies"
        case .videoGameArcades: "video_game_arcades"
        case .videoTapeRentalStores: "video_tape_rental_stores"
        case .vocationalTradeSchools: "vocational_trade_schools"
        case .watchJewelryRepair: "watch_jewelry_repair"
        case .weldingRepair: "welding_repair"
        case .wholesaleClubs: "wholesale_clubs"
        case .wigAndToupeeStores: "wig_and_toupee_stores"
        case .wiresMoneyOrders: "wires_money_orders"
        case .womensAccessoryAndSpecialtyShops: "womens_accessory_and_specialty_shops"
        case .womensReadyToWearStores: "womens_ready_to_wear_stores"
        case .wreckingAndSalvageYards: "wrecking_and_salvage_yards"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingCardholderAuthorizationControls.BlockedCardPresences {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_present": .notPresent
            case "present": .present
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notPresent: "not_present"
        case .present: "present"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingCardholderAuthorizationControls.BlockedCategories {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ac_refrigeration_repair": .acRefrigerationRepair
            case "accounting_bookkeeping_services": .accountingBookkeepingServices
            case "advertising_services": .advertisingServices
            case "agricultural_cooperative": .agriculturalCooperative
            case "airlines_air_carriers": .airlinesAirCarriers
            case "airports_flying_fields": .airportsFlyingFields
            case "ambulance_services": .ambulanceServices
            case "amusement_parks_carnivals": .amusementParksCarnivals
            case "antique_reproductions": .antiqueReproductions
            case "antique_shops": .antiqueShops
            case "aquariums": .aquariums
            case "architectural_surveying_services": .architecturalSurveyingServices
            case "art_dealers_and_galleries": .artDealersAndGalleries
            case "artists_supply_and_craft_shops": .artistsSupplyAndCraftShops
            case "auto_and_home_supply_stores": .autoAndHomeSupplyStores
            case "auto_body_repair_shops": .autoBodyRepairShops
            case "auto_paint_shops": .autoPaintShops
            case "auto_service_shops": .autoServiceShops
            case "automated_cash_disburse": .automatedCashDisburse
            case "automated_fuel_dispensers": .automatedFuelDispensers
            case "automobile_associations": .automobileAssociations
            case "automotive_parts_and_accessories_stores": .automotivePartsAndAccessoriesStores
            case "automotive_tire_stores": .automotiveTireStores
            case "bail_and_bond_payments": .bailAndBondPayments
            case "bakeries": .bakeries
            case "bands_orchestras": .bandsOrchestras
            case "barber_and_beauty_shops": .barberAndBeautyShops
            case "betting_casino_gambling": .bettingCasinoGambling
            case "bicycle_shops": .bicycleShops
            case "billiard_pool_establishments": .billiardPoolEstablishments
            case "boat_dealers": .boatDealers
            case "boat_rentals_and_leases": .boatRentalsAndLeases
            case "book_stores": .bookStores
            case "books_periodicals_and_newspapers": .booksPeriodicalsAndNewspapers
            case "bowling_alleys": .bowlingAlleys
            case "bus_lines": .busLines
            case "business_secretarial_schools": .businessSecretarialSchools
            case "buying_shopping_services": .buyingShoppingServices
            case "cable_satellite_and_other_pay_television_and_radio": .cableSatelliteAndOtherPayTelevisionAndRadio
            case "camera_and_photographic_supply_stores": .cameraAndPhotographicSupplyStores
            case "candy_nut_and_confectionery_stores": .candyNutAndConfectioneryStores
            case "car_and_truck_dealers_new_used": .carAndTruckDealersNewUsed
            case "car_and_truck_dealers_used_only": .carAndTruckDealersUsedOnly
            case "car_rental_agencies": .carRentalAgencies
            case "car_washes": .carWashes
            case "carpentry_services": .carpentryServices
            case "carpet_upholstery_cleaning": .carpetUpholsteryCleaning
            case "caterers": .caterers
            case "charitable_and_social_service_organizations_fundraising": .charitableAndSocialServiceOrganizationsFundraising
            case "chemicals_and_allied_products": .chemicalsAndAlliedProducts
            case "child_care_services": .childCareServices
            case "childrens_and_infants_wear_stores": .childrensAndInfantsWearStores
            case "chiropodists_podiatrists": .chiropodistsPodiatrists
            case "chiropractors": .chiropractors
            case "cigar_stores_and_stands": .cigarStoresAndStands
            case "civic_social_fraternal_associations": .civicSocialFraternalAssociations
            case "cleaning_and_maintenance": .cleaningAndMaintenance
            case "clothing_rental": .clothingRental
            case "colleges_universities": .collegesUniversities
            case "commercial_equipment": .commercialEquipment
            case "commercial_footwear": .commercialFootwear
            case "commercial_photography_art_and_graphics": .commercialPhotographyArtAndGraphics
            case "commuter_transport_and_ferries": .commuterTransportAndFerries
            case "computer_network_services": .computerNetworkServices
            case "computer_programming": .computerProgramming
            case "computer_repair": .computerRepair
            case "computer_software_stores": .computerSoftwareStores
            case "computers_peripherals_and_software": .computersPeripheralsAndSoftware
            case "concrete_work_services": .concreteWorkServices
            case "construction_materials": .constructionMaterials
            case "consulting_public_relations": .consultingPublicRelations
            case "correspondence_schools": .correspondenceSchools
            case "cosmetic_stores": .cosmeticStores
            case "counseling_services": .counselingServices
            case "country_clubs": .countryClubs
            case "courier_services": .courierServices
            case "court_costs": .courtCosts
            case "credit_reporting_agencies": .creditReportingAgencies
            case "cruise_lines": .cruiseLines
            case "dairy_products_stores": .dairyProductsStores
            case "dance_hall_studios_schools": .danceHallStudiosSchools
            case "dating_escort_services": .datingEscortServices
            case "dentists_orthodontists": .dentistsOrthodontists
            case "department_stores": .departmentStores
            case "detective_agencies": .detectiveAgencies
            case "digital_goods_applications": .digitalGoodsApplications
            case "digital_goods_games": .digitalGoodsGames
            case "digital_goods_large_volume": .digitalGoodsLargeVolume
            case "digital_goods_media": .digitalGoodsMedia
            case "direct_marketing_catalog_merchant": .directMarketingCatalogMerchant
            case "direct_marketing_combination_catalog_and_retail_merchant": .directMarketingCombinationCatalogAndRetailMerchant
            case "direct_marketing_inbound_telemarketing": .directMarketingInboundTelemarketing
            case "direct_marketing_insurance_services": .directMarketingInsuranceServices
            case "direct_marketing_other": .directMarketingOther
            case "direct_marketing_outbound_telemarketing": .directMarketingOutboundTelemarketing
            case "direct_marketing_subscription": .directMarketingSubscription
            case "direct_marketing_travel": .directMarketingTravel
            case "discount_stores": .discountStores
            case "doctors": .doctors
            case "door_to_door_sales": .doorToDoorSales
            case "drapery_window_covering_and_upholstery_stores": .draperyWindowCoveringAndUpholsteryStores
            case "drinking_places": .drinkingPlaces
            case "drug_stores_and_pharmacies": .drugStoresAndPharmacies
            case "drugs_drug_proprietaries_and_druggist_sundries": .drugsDrugProprietariesAndDruggistSundries
            case "dry_cleaners": .dryCleaners
            case "durable_goods": .durableGoods
            case "duty_free_stores": .dutyFreeStores
            case "eating_places_restaurants": .eatingPlacesRestaurants
            case "educational_services": .educationalServices
            case "electric_razor_stores": .electricRazorStores
            case "electric_vehicle_charging": .electricVehicleCharging
            case "electrical_parts_and_equipment": .electricalPartsAndEquipment
            case "electrical_services": .electricalServices
            case "electronics_repair_shops": .electronicsRepairShops
            case "electronics_stores": .electronicsStores
            case "elementary_secondary_schools": .elementarySecondarySchools
            case "emergency_services_gcas_visa_use_only": .emergencyServicesGcasVisaUseOnly
            case "employment_temp_agencies": .employmentTempAgencies
            case "equipment_rental": .equipmentRental
            case "exterminating_services": .exterminatingServices
            case "family_clothing_stores": .familyClothingStores
            case "fast_food_restaurants": .fastFoodRestaurants
            case "financial_institutions": .financialInstitutions
            case "fines_government_administrative_entities": .finesGovernmentAdministrativeEntities
            case "fireplace_fireplace_screens_and_accessories_stores": .fireplaceFireplaceScreensAndAccessoriesStores
            case "floor_covering_stores": .floorCoveringStores
            case "florists": .florists
            case "florists_supplies_nursery_stock_and_flowers": .floristsSuppliesNurseryStockAndFlowers
            case "freezer_and_locker_meat_provisioners": .freezerAndLockerMeatProvisioners
            case "fuel_dealers_non_automotive": .fuelDealersNonAutomotive
            case "funeral_services_crematories": .funeralServicesCrematories
            case "furniture_home_furnishings_and_equipment_stores_except_appliances": .furnitureHomeFurnishingsAndEquipmentStoresExceptAppliances
            case "furniture_repair_refinishing": .furnitureRepairRefinishing
            case "furriers_and_fur_shops": .furriersAndFurShops
            case "general_services": .generalServices
            case "gift_card_novelty_and_souvenir_shops": .giftCardNoveltyAndSouvenirShops
            case "glass_paint_and_wallpaper_stores": .glassPaintAndWallpaperStores
            case "glassware_crystal_stores": .glasswareCrystalStores
            case "golf_courses_public": .golfCoursesPublic
            case "government_licensed_horse_dog_racing_us_region_only": .governmentLicensedHorseDogRacingUsRegionOnly
            case "government_licensed_online_casions_online_gambling_us_region_only": .governmentLicensedOnlineCasionsOnlineGamblingUsRegionOnly
            case "government_owned_lotteries_non_us_region": .governmentOwnedLotteriesNonUsRegion
            case "government_owned_lotteries_us_region_only": .governmentOwnedLotteriesUsRegionOnly
            case "government_services": .governmentServices
            case "grocery_stores_supermarkets": .groceryStoresSupermarkets
            case "hardware_equipment_and_supplies": .hardwareEquipmentAndSupplies
            case "hardware_stores": .hardwareStores
            case "health_and_beauty_spas": .healthAndBeautySpas
            case "hearing_aids_sales_and_supplies": .hearingAidsSalesAndSupplies
            case "heating_plumbing_a_c": .heatingPlumbingAC
            case "hobby_toy_and_game_shops": .hobbyToyAndGameShops
            case "home_supply_warehouse_stores": .homeSupplyWarehouseStores
            case "hospitals": .hospitals
            case "hotels_motels_and_resorts": .hotelsMotelsAndResorts
            case "household_appliance_stores": .householdApplianceStores
            case "industrial_supplies": .industrialSupplies
            case "information_retrieval_services": .informationRetrievalServices
            case "insurance_default": .insuranceDefault
            case "insurance_underwriting_premiums": .insuranceUnderwritingPremiums
            case "intra_company_purchases": .intraCompanyPurchases
            case "jewelry_stores_watches_clocks_and_silverware_stores": .jewelryStoresWatchesClocksAndSilverwareStores
            case "landscaping_services": .landscapingServices
            case "laundries": .laundries
            case "laundry_cleaning_services": .laundryCleaningServices
            case "legal_services_attorneys": .legalServicesAttorneys
            case "luggage_and_leather_goods_stores": .luggageAndLeatherGoodsStores
            case "lumber_building_materials_stores": .lumberBuildingMaterialsStores
            case "manual_cash_disburse": .manualCashDisburse
            case "marinas_service_and_supplies": .marinasServiceAndSupplies
            case "marketplaces": .marketplaces
            case "masonry_stonework_and_plaster": .masonryStoneworkAndPlaster
            case "massage_parlors": .massageParlors
            case "medical_and_dental_labs": .medicalAndDentalLabs
            case "medical_dental_ophthalmic_and_hospital_equipment_and_supplies": .medicalDentalOphthalmicAndHospitalEquipmentAndSupplies
            case "medical_services": .medicalServices
            case "membership_organizations": .membershipOrganizations
            case "mens_and_boys_clothing_and_accessories_stores": .mensAndBoysClothingAndAccessoriesStores
            case "mens_womens_clothing_stores": .mensWomensClothingStores
            case "metal_service_centers": .metalServiceCenters
            case "miscellaneous": .miscellaneous
            case "miscellaneous_apparel_and_accessory_shops": .miscellaneousApparelAndAccessoryShops
            case "miscellaneous_auto_dealers": .miscellaneousAutoDealers
            case "miscellaneous_business_services": .miscellaneousBusinessServices
            case "miscellaneous_food_stores": .miscellaneousFoodStores
            case "miscellaneous_general_merchandise": .miscellaneousGeneralMerchandise
            case "miscellaneous_general_services": .miscellaneousGeneralServices
            case "miscellaneous_home_furnishing_specialty_stores": .miscellaneousHomeFurnishingSpecialtyStores
            case "miscellaneous_publishing_and_printing": .miscellaneousPublishingAndPrinting
            case "miscellaneous_recreation_services": .miscellaneousRecreationServices
            case "miscellaneous_repair_shops": .miscellaneousRepairShops
            case "miscellaneous_specialty_retail": .miscellaneousSpecialtyRetail
            case "mobile_home_dealers": .mobileHomeDealers
            case "motion_picture_theaters": .motionPictureTheaters
            case "motor_freight_carriers_and_trucking": .motorFreightCarriersAndTrucking
            case "motor_homes_dealers": .motorHomesDealers
            case "motor_vehicle_supplies_and_new_parts": .motorVehicleSuppliesAndNewParts
            case "motorcycle_shops_and_dealers": .motorcycleShopsAndDealers
            case "motorcycle_shops_dealers": .motorcycleShopsDealers
            case "music_stores_musical_instruments_pianos_and_sheet_music": .musicStoresMusicalInstrumentsPianosAndSheetMusic
            case "news_dealers_and_newsstands": .newsDealersAndNewsstands
            case "non_fi_money_orders": .nonFiMoneyOrders
            case "non_fi_stored_value_card_purchase_load": .nonFiStoredValueCardPurchaseLoad
            case "nondurable_goods": .nondurableGoods
            case "nurseries_lawn_and_garden_supply_stores": .nurseriesLawnAndGardenSupplyStores
            case "nursing_personal_care": .nursingPersonalCare
            case "office_and_commercial_furniture": .officeAndCommercialFurniture
            case "opticians_eyeglasses": .opticiansEyeglasses
            case "optometrists_ophthalmologist": .optometristsOphthalmologist
            case "orthopedic_goods_prosthetic_devices": .orthopedicGoodsProstheticDevices
            case "osteopaths": .osteopaths
            case "package_stores_beer_wine_and_liquor": .packageStoresBeerWineAndLiquor
            case "paints_varnishes_and_supplies": .paintsVarnishesAndSupplies
            case "parking_lots_garages": .parkingLotsGarages
            case "passenger_railways": .passengerRailways
            case "pawn_shops": .pawnShops
            case "pet_shops_pet_food_and_supplies": .petShopsPetFoodAndSupplies
            case "petroleum_and_petroleum_products": .petroleumAndPetroleumProducts
            case "photo_developing": .photoDeveloping
            case "photographic_photocopy_microfilm_equipment_and_supplies": .photographicPhotocopyMicrofilmEquipmentAndSupplies
            case "photographic_studios": .photographicStudios
            case "picture_video_production": .pictureVideoProduction
            case "piece_goods_notions_and_other_dry_goods": .pieceGoodsNotionsAndOtherDryGoods
            case "plumbing_heating_equipment_and_supplies": .plumbingHeatingEquipmentAndSupplies
            case "political_organizations": .politicalOrganizations
            case "postal_services_government_only": .postalServicesGovernmentOnly
            case "precious_stones_and_metals_watches_and_jewelry": .preciousStonesAndMetalsWatchesAndJewelry
            case "professional_services": .professionalServices
            case "public_warehousing_and_storage": .publicWarehousingAndStorage
            case "quick_copy_repro_and_blueprint": .quickCopyReproAndBlueprint
            case "railroads": .railroads
            case "real_estate_agents_and_managers_rentals": .realEstateAgentsAndManagersRentals
            case "record_stores": .recordStores
            case "recreational_vehicle_rentals": .recreationalVehicleRentals
            case "religious_goods_stores": .religiousGoodsStores
            case "religious_organizations": .religiousOrganizations
            case "roofing_siding_sheet_metal": .roofingSidingSheetMetal
            case "secretarial_support_services": .secretarialSupportServices
            case "security_brokers_dealers": .securityBrokersDealers
            case "service_stations": .serviceStations
            case "sewing_needlework_fabric_and_piece_goods_stores": .sewingNeedleworkFabricAndPieceGoodsStores
            case "shoe_repair_hat_cleaning": .shoeRepairHatCleaning
            case "shoe_stores": .shoeStores
            case "small_appliance_repair": .smallApplianceRepair
            case "snowmobile_dealers": .snowmobileDealers
            case "special_trade_services": .specialTradeServices
            case "specialty_cleaning": .specialtyCleaning
            case "sporting_goods_stores": .sportingGoodsStores
            case "sporting_recreation_camps": .sportingRecreationCamps
            case "sports_and_riding_apparel_stores": .sportsAndRidingApparelStores
            case "sports_clubs_fields": .sportsClubsFields
            case "stamp_and_coin_stores": .stampAndCoinStores
            case "stationary_office_supplies_printing_and_writing_paper": .stationaryOfficeSuppliesPrintingAndWritingPaper
            case "stationery_stores_office_and_school_supply_stores": .stationeryStoresOfficeAndSchoolSupplyStores
            case "swimming_pools_sales": .swimmingPoolsSales
            case "t_ui_travel_germany": .tUiTravelGermany
            case "tailors_alterations": .tailorsAlterations
            case "tax_payments_government_agencies": .taxPaymentsGovernmentAgencies
            case "tax_preparation_services": .taxPreparationServices
            case "taxicabs_limousines": .taxicabsLimousines
            case "telecommunication_equipment_and_telephone_sales": .telecommunicationEquipmentAndTelephoneSales
            case "telecommunication_services": .telecommunicationServices
            case "telegraph_services": .telegraphServices
            case "tent_and_awning_shops": .tentAndAwningShops
            case "testing_laboratories": .testingLaboratories
            case "theatrical_ticket_agencies": .theatricalTicketAgencies
            case "timeshares": .timeshares
            case "tire_retreading_and_repair": .tireRetreadingAndRepair
            case "tolls_bridge_fees": .tollsBridgeFees
            case "tourist_attractions_and_exhibits": .touristAttractionsAndExhibits
            case "towing_services": .towingServices
            case "trailer_parks_campgrounds": .trailerParksCampgrounds
            case "transportation_services": .transportationServices
            case "travel_agencies_tour_operators": .travelAgenciesTourOperators
            case "truck_stop_iteration": .truckStopIteration
            case "truck_utility_trailer_rentals": .truckUtilityTrailerRentals
            case "typesetting_plate_making_and_related_services": .typesettingPlateMakingAndRelatedServices
            case "typewriter_stores": .typewriterStores
            case "u_s_federal_government_agencies_or_departments": .uSFederalGovernmentAgenciesOrDepartments
            case "uniforms_commercial_clothing": .uniformsCommercialClothing
            case "used_merchandise_and_secondhand_stores": .usedMerchandiseAndSecondhandStores
            case "utilities": .utilities
            case "variety_stores": .varietyStores
            case "veterinary_services": .veterinaryServices
            case "video_amusement_game_supplies": .videoAmusementGameSupplies
            case "video_game_arcades": .videoGameArcades
            case "video_tape_rental_stores": .videoTapeRentalStores
            case "vocational_trade_schools": .vocationalTradeSchools
            case "watch_jewelry_repair": .watchJewelryRepair
            case "welding_repair": .weldingRepair
            case "wholesale_clubs": .wholesaleClubs
            case "wig_and_toupee_stores": .wigAndToupeeStores
            case "wires_money_orders": .wiresMoneyOrders
            case "womens_accessory_and_specialty_shops": .womensAccessoryAndSpecialtyShops
            case "womens_ready_to_wear_stores": .womensReadyToWearStores
            case "wrecking_and_salvage_yards": .wreckingAndSalvageYards
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .acRefrigerationRepair: "ac_refrigeration_repair"
        case .accountingBookkeepingServices: "accounting_bookkeeping_services"
        case .advertisingServices: "advertising_services"
        case .agriculturalCooperative: "agricultural_cooperative"
        case .airlinesAirCarriers: "airlines_air_carriers"
        case .airportsFlyingFields: "airports_flying_fields"
        case .ambulanceServices: "ambulance_services"
        case .amusementParksCarnivals: "amusement_parks_carnivals"
        case .antiqueReproductions: "antique_reproductions"
        case .antiqueShops: "antique_shops"
        case .aquariums: "aquariums"
        case .architecturalSurveyingServices: "architectural_surveying_services"
        case .artDealersAndGalleries: "art_dealers_and_galleries"
        case .artistsSupplyAndCraftShops: "artists_supply_and_craft_shops"
        case .autoAndHomeSupplyStores: "auto_and_home_supply_stores"
        case .autoBodyRepairShops: "auto_body_repair_shops"
        case .autoPaintShops: "auto_paint_shops"
        case .autoServiceShops: "auto_service_shops"
        case .automatedCashDisburse: "automated_cash_disburse"
        case .automatedFuelDispensers: "automated_fuel_dispensers"
        case .automobileAssociations: "automobile_associations"
        case .automotivePartsAndAccessoriesStores: "automotive_parts_and_accessories_stores"
        case .automotiveTireStores: "automotive_tire_stores"
        case .bailAndBondPayments: "bail_and_bond_payments"
        case .bakeries: "bakeries"
        case .bandsOrchestras: "bands_orchestras"
        case .barberAndBeautyShops: "barber_and_beauty_shops"
        case .bettingCasinoGambling: "betting_casino_gambling"
        case .bicycleShops: "bicycle_shops"
        case .billiardPoolEstablishments: "billiard_pool_establishments"
        case .boatDealers: "boat_dealers"
        case .boatRentalsAndLeases: "boat_rentals_and_leases"
        case .bookStores: "book_stores"
        case .booksPeriodicalsAndNewspapers: "books_periodicals_and_newspapers"
        case .bowlingAlleys: "bowling_alleys"
        case .busLines: "bus_lines"
        case .businessSecretarialSchools: "business_secretarial_schools"
        case .buyingShoppingServices: "buying_shopping_services"
        case .cableSatelliteAndOtherPayTelevisionAndRadio: "cable_satellite_and_other_pay_television_and_radio"
        case .cameraAndPhotographicSupplyStores: "camera_and_photographic_supply_stores"
        case .candyNutAndConfectioneryStores: "candy_nut_and_confectionery_stores"
        case .carAndTruckDealersNewUsed: "car_and_truck_dealers_new_used"
        case .carAndTruckDealersUsedOnly: "car_and_truck_dealers_used_only"
        case .carRentalAgencies: "car_rental_agencies"
        case .carWashes: "car_washes"
        case .carpentryServices: "carpentry_services"
        case .carpetUpholsteryCleaning: "carpet_upholstery_cleaning"
        case .caterers: "caterers"
        case .charitableAndSocialServiceOrganizationsFundraising: "charitable_and_social_service_organizations_fundraising"
        case .chemicalsAndAlliedProducts: "chemicals_and_allied_products"
        case .childCareServices: "child_care_services"
        case .childrensAndInfantsWearStores: "childrens_and_infants_wear_stores"
        case .chiropodistsPodiatrists: "chiropodists_podiatrists"
        case .chiropractors: "chiropractors"
        case .cigarStoresAndStands: "cigar_stores_and_stands"
        case .civicSocialFraternalAssociations: "civic_social_fraternal_associations"
        case .cleaningAndMaintenance: "cleaning_and_maintenance"
        case .clothingRental: "clothing_rental"
        case .collegesUniversities: "colleges_universities"
        case .commercialEquipment: "commercial_equipment"
        case .commercialFootwear: "commercial_footwear"
        case .commercialPhotographyArtAndGraphics: "commercial_photography_art_and_graphics"
        case .commuterTransportAndFerries: "commuter_transport_and_ferries"
        case .computerNetworkServices: "computer_network_services"
        case .computerProgramming: "computer_programming"
        case .computerRepair: "computer_repair"
        case .computerSoftwareStores: "computer_software_stores"
        case .computersPeripheralsAndSoftware: "computers_peripherals_and_software"
        case .concreteWorkServices: "concrete_work_services"
        case .constructionMaterials: "construction_materials"
        case .consultingPublicRelations: "consulting_public_relations"
        case .correspondenceSchools: "correspondence_schools"
        case .cosmeticStores: "cosmetic_stores"
        case .counselingServices: "counseling_services"
        case .countryClubs: "country_clubs"
        case .courierServices: "courier_services"
        case .courtCosts: "court_costs"
        case .creditReportingAgencies: "credit_reporting_agencies"
        case .cruiseLines: "cruise_lines"
        case .dairyProductsStores: "dairy_products_stores"
        case .danceHallStudiosSchools: "dance_hall_studios_schools"
        case .datingEscortServices: "dating_escort_services"
        case .dentistsOrthodontists: "dentists_orthodontists"
        case .departmentStores: "department_stores"
        case .detectiveAgencies: "detective_agencies"
        case .digitalGoodsApplications: "digital_goods_applications"
        case .digitalGoodsGames: "digital_goods_games"
        case .digitalGoodsLargeVolume: "digital_goods_large_volume"
        case .digitalGoodsMedia: "digital_goods_media"
        case .directMarketingCatalogMerchant: "direct_marketing_catalog_merchant"
        case .directMarketingCombinationCatalogAndRetailMerchant: "direct_marketing_combination_catalog_and_retail_merchant"
        case .directMarketingInboundTelemarketing: "direct_marketing_inbound_telemarketing"
        case .directMarketingInsuranceServices: "direct_marketing_insurance_services"
        case .directMarketingOther: "direct_marketing_other"
        case .directMarketingOutboundTelemarketing: "direct_marketing_outbound_telemarketing"
        case .directMarketingSubscription: "direct_marketing_subscription"
        case .directMarketingTravel: "direct_marketing_travel"
        case .discountStores: "discount_stores"
        case .doctors: "doctors"
        case .doorToDoorSales: "door_to_door_sales"
        case .draperyWindowCoveringAndUpholsteryStores: "drapery_window_covering_and_upholstery_stores"
        case .drinkingPlaces: "drinking_places"
        case .drugStoresAndPharmacies: "drug_stores_and_pharmacies"
        case .drugsDrugProprietariesAndDruggistSundries: "drugs_drug_proprietaries_and_druggist_sundries"
        case .dryCleaners: "dry_cleaners"
        case .durableGoods: "durable_goods"
        case .dutyFreeStores: "duty_free_stores"
        case .eatingPlacesRestaurants: "eating_places_restaurants"
        case .educationalServices: "educational_services"
        case .electricRazorStores: "electric_razor_stores"
        case .electricVehicleCharging: "electric_vehicle_charging"
        case .electricalPartsAndEquipment: "electrical_parts_and_equipment"
        case .electricalServices: "electrical_services"
        case .electronicsRepairShops: "electronics_repair_shops"
        case .electronicsStores: "electronics_stores"
        case .elementarySecondarySchools: "elementary_secondary_schools"
        case .emergencyServicesGcasVisaUseOnly: "emergency_services_gcas_visa_use_only"
        case .employmentTempAgencies: "employment_temp_agencies"
        case .equipmentRental: "equipment_rental"
        case .exterminatingServices: "exterminating_services"
        case .familyClothingStores: "family_clothing_stores"
        case .fastFoodRestaurants: "fast_food_restaurants"
        case .financialInstitutions: "financial_institutions"
        case .finesGovernmentAdministrativeEntities: "fines_government_administrative_entities"
        case .fireplaceFireplaceScreensAndAccessoriesStores: "fireplace_fireplace_screens_and_accessories_stores"
        case .floorCoveringStores: "floor_covering_stores"
        case .florists: "florists"
        case .floristsSuppliesNurseryStockAndFlowers: "florists_supplies_nursery_stock_and_flowers"
        case .freezerAndLockerMeatProvisioners: "freezer_and_locker_meat_provisioners"
        case .fuelDealersNonAutomotive: "fuel_dealers_non_automotive"
        case .funeralServicesCrematories: "funeral_services_crematories"
        case .furnitureHomeFurnishingsAndEquipmentStoresExceptAppliances: "furniture_home_furnishings_and_equipment_stores_except_appliances"
        case .furnitureRepairRefinishing: "furniture_repair_refinishing"
        case .furriersAndFurShops: "furriers_and_fur_shops"
        case .generalServices: "general_services"
        case .giftCardNoveltyAndSouvenirShops: "gift_card_novelty_and_souvenir_shops"
        case .glassPaintAndWallpaperStores: "glass_paint_and_wallpaper_stores"
        case .glasswareCrystalStores: "glassware_crystal_stores"
        case .golfCoursesPublic: "golf_courses_public"
        case .governmentLicensedHorseDogRacingUsRegionOnly: "government_licensed_horse_dog_racing_us_region_only"
        case .governmentLicensedOnlineCasionsOnlineGamblingUsRegionOnly: "government_licensed_online_casions_online_gambling_us_region_only"
        case .governmentOwnedLotteriesNonUsRegion: "government_owned_lotteries_non_us_region"
        case .governmentOwnedLotteriesUsRegionOnly: "government_owned_lotteries_us_region_only"
        case .governmentServices: "government_services"
        case .groceryStoresSupermarkets: "grocery_stores_supermarkets"
        case .hardwareEquipmentAndSupplies: "hardware_equipment_and_supplies"
        case .hardwareStores: "hardware_stores"
        case .healthAndBeautySpas: "health_and_beauty_spas"
        case .hearingAidsSalesAndSupplies: "hearing_aids_sales_and_supplies"
        case .heatingPlumbingAC: "heating_plumbing_a_c"
        case .hobbyToyAndGameShops: "hobby_toy_and_game_shops"
        case .homeSupplyWarehouseStores: "home_supply_warehouse_stores"
        case .hospitals: "hospitals"
        case .hotelsMotelsAndResorts: "hotels_motels_and_resorts"
        case .householdApplianceStores: "household_appliance_stores"
        case .industrialSupplies: "industrial_supplies"
        case .informationRetrievalServices: "information_retrieval_services"
        case .insuranceDefault: "insurance_default"
        case .insuranceUnderwritingPremiums: "insurance_underwriting_premiums"
        case .intraCompanyPurchases: "intra_company_purchases"
        case .jewelryStoresWatchesClocksAndSilverwareStores: "jewelry_stores_watches_clocks_and_silverware_stores"
        case .landscapingServices: "landscaping_services"
        case .laundries: "laundries"
        case .laundryCleaningServices: "laundry_cleaning_services"
        case .legalServicesAttorneys: "legal_services_attorneys"
        case .luggageAndLeatherGoodsStores: "luggage_and_leather_goods_stores"
        case .lumberBuildingMaterialsStores: "lumber_building_materials_stores"
        case .manualCashDisburse: "manual_cash_disburse"
        case .marinasServiceAndSupplies: "marinas_service_and_supplies"
        case .marketplaces: "marketplaces"
        case .masonryStoneworkAndPlaster: "masonry_stonework_and_plaster"
        case .massageParlors: "massage_parlors"
        case .medicalAndDentalLabs: "medical_and_dental_labs"
        case .medicalDentalOphthalmicAndHospitalEquipmentAndSupplies: "medical_dental_ophthalmic_and_hospital_equipment_and_supplies"
        case .medicalServices: "medical_services"
        case .membershipOrganizations: "membership_organizations"
        case .mensAndBoysClothingAndAccessoriesStores: "mens_and_boys_clothing_and_accessories_stores"
        case .mensWomensClothingStores: "mens_womens_clothing_stores"
        case .metalServiceCenters: "metal_service_centers"
        case .miscellaneous: "miscellaneous"
        case .miscellaneousApparelAndAccessoryShops: "miscellaneous_apparel_and_accessory_shops"
        case .miscellaneousAutoDealers: "miscellaneous_auto_dealers"
        case .miscellaneousBusinessServices: "miscellaneous_business_services"
        case .miscellaneousFoodStores: "miscellaneous_food_stores"
        case .miscellaneousGeneralMerchandise: "miscellaneous_general_merchandise"
        case .miscellaneousGeneralServices: "miscellaneous_general_services"
        case .miscellaneousHomeFurnishingSpecialtyStores: "miscellaneous_home_furnishing_specialty_stores"
        case .miscellaneousPublishingAndPrinting: "miscellaneous_publishing_and_printing"
        case .miscellaneousRecreationServices: "miscellaneous_recreation_services"
        case .miscellaneousRepairShops: "miscellaneous_repair_shops"
        case .miscellaneousSpecialtyRetail: "miscellaneous_specialty_retail"
        case .mobileHomeDealers: "mobile_home_dealers"
        case .motionPictureTheaters: "motion_picture_theaters"
        case .motorFreightCarriersAndTrucking: "motor_freight_carriers_and_trucking"
        case .motorHomesDealers: "motor_homes_dealers"
        case .motorVehicleSuppliesAndNewParts: "motor_vehicle_supplies_and_new_parts"
        case .motorcycleShopsAndDealers: "motorcycle_shops_and_dealers"
        case .motorcycleShopsDealers: "motorcycle_shops_dealers"
        case .musicStoresMusicalInstrumentsPianosAndSheetMusic: "music_stores_musical_instruments_pianos_and_sheet_music"
        case .newsDealersAndNewsstands: "news_dealers_and_newsstands"
        case .nonFiMoneyOrders: "non_fi_money_orders"
        case .nonFiStoredValueCardPurchaseLoad: "non_fi_stored_value_card_purchase_load"
        case .nondurableGoods: "nondurable_goods"
        case .nurseriesLawnAndGardenSupplyStores: "nurseries_lawn_and_garden_supply_stores"
        case .nursingPersonalCare: "nursing_personal_care"
        case .officeAndCommercialFurniture: "office_and_commercial_furniture"
        case .opticiansEyeglasses: "opticians_eyeglasses"
        case .optometristsOphthalmologist: "optometrists_ophthalmologist"
        case .orthopedicGoodsProstheticDevices: "orthopedic_goods_prosthetic_devices"
        case .osteopaths: "osteopaths"
        case .packageStoresBeerWineAndLiquor: "package_stores_beer_wine_and_liquor"
        case .paintsVarnishesAndSupplies: "paints_varnishes_and_supplies"
        case .parkingLotsGarages: "parking_lots_garages"
        case .passengerRailways: "passenger_railways"
        case .pawnShops: "pawn_shops"
        case .petShopsPetFoodAndSupplies: "pet_shops_pet_food_and_supplies"
        case .petroleumAndPetroleumProducts: "petroleum_and_petroleum_products"
        case .photoDeveloping: "photo_developing"
        case .photographicPhotocopyMicrofilmEquipmentAndSupplies: "photographic_photocopy_microfilm_equipment_and_supplies"
        case .photographicStudios: "photographic_studios"
        case .pictureVideoProduction: "picture_video_production"
        case .pieceGoodsNotionsAndOtherDryGoods: "piece_goods_notions_and_other_dry_goods"
        case .plumbingHeatingEquipmentAndSupplies: "plumbing_heating_equipment_and_supplies"
        case .politicalOrganizations: "political_organizations"
        case .postalServicesGovernmentOnly: "postal_services_government_only"
        case .preciousStonesAndMetalsWatchesAndJewelry: "precious_stones_and_metals_watches_and_jewelry"
        case .professionalServices: "professional_services"
        case .publicWarehousingAndStorage: "public_warehousing_and_storage"
        case .quickCopyReproAndBlueprint: "quick_copy_repro_and_blueprint"
        case .railroads: "railroads"
        case .realEstateAgentsAndManagersRentals: "real_estate_agents_and_managers_rentals"
        case .recordStores: "record_stores"
        case .recreationalVehicleRentals: "recreational_vehicle_rentals"
        case .religiousGoodsStores: "religious_goods_stores"
        case .religiousOrganizations: "religious_organizations"
        case .roofingSidingSheetMetal: "roofing_siding_sheet_metal"
        case .secretarialSupportServices: "secretarial_support_services"
        case .securityBrokersDealers: "security_brokers_dealers"
        case .serviceStations: "service_stations"
        case .sewingNeedleworkFabricAndPieceGoodsStores: "sewing_needlework_fabric_and_piece_goods_stores"
        case .shoeRepairHatCleaning: "shoe_repair_hat_cleaning"
        case .shoeStores: "shoe_stores"
        case .smallApplianceRepair: "small_appliance_repair"
        case .snowmobileDealers: "snowmobile_dealers"
        case .specialTradeServices: "special_trade_services"
        case .specialtyCleaning: "specialty_cleaning"
        case .sportingGoodsStores: "sporting_goods_stores"
        case .sportingRecreationCamps: "sporting_recreation_camps"
        case .sportsAndRidingApparelStores: "sports_and_riding_apparel_stores"
        case .sportsClubsFields: "sports_clubs_fields"
        case .stampAndCoinStores: "stamp_and_coin_stores"
        case .stationaryOfficeSuppliesPrintingAndWritingPaper: "stationary_office_supplies_printing_and_writing_paper"
        case .stationeryStoresOfficeAndSchoolSupplyStores: "stationery_stores_office_and_school_supply_stores"
        case .swimmingPoolsSales: "swimming_pools_sales"
        case .tUiTravelGermany: "t_ui_travel_germany"
        case .tailorsAlterations: "tailors_alterations"
        case .taxPaymentsGovernmentAgencies: "tax_payments_government_agencies"
        case .taxPreparationServices: "tax_preparation_services"
        case .taxicabsLimousines: "taxicabs_limousines"
        case .telecommunicationEquipmentAndTelephoneSales: "telecommunication_equipment_and_telephone_sales"
        case .telecommunicationServices: "telecommunication_services"
        case .telegraphServices: "telegraph_services"
        case .tentAndAwningShops: "tent_and_awning_shops"
        case .testingLaboratories: "testing_laboratories"
        case .theatricalTicketAgencies: "theatrical_ticket_agencies"
        case .timeshares: "timeshares"
        case .tireRetreadingAndRepair: "tire_retreading_and_repair"
        case .tollsBridgeFees: "tolls_bridge_fees"
        case .touristAttractionsAndExhibits: "tourist_attractions_and_exhibits"
        case .towingServices: "towing_services"
        case .trailerParksCampgrounds: "trailer_parks_campgrounds"
        case .transportationServices: "transportation_services"
        case .travelAgenciesTourOperators: "travel_agencies_tour_operators"
        case .truckStopIteration: "truck_stop_iteration"
        case .truckUtilityTrailerRentals: "truck_utility_trailer_rentals"
        case .typesettingPlateMakingAndRelatedServices: "typesetting_plate_making_and_related_services"
        case .typewriterStores: "typewriter_stores"
        case .uSFederalGovernmentAgenciesOrDepartments: "u_s_federal_government_agencies_or_departments"
        case .uniformsCommercialClothing: "uniforms_commercial_clothing"
        case .usedMerchandiseAndSecondhandStores: "used_merchandise_and_secondhand_stores"
        case .utilities: "utilities"
        case .varietyStores: "variety_stores"
        case .veterinaryServices: "veterinary_services"
        case .videoAmusementGameSupplies: "video_amusement_game_supplies"
        case .videoGameArcades: "video_game_arcades"
        case .videoTapeRentalStores: "video_tape_rental_stores"
        case .vocationalTradeSchools: "vocational_trade_schools"
        case .watchJewelryRepair: "watch_jewelry_repair"
        case .weldingRepair: "welding_repair"
        case .wholesaleClubs: "wholesale_clubs"
        case .wigAndToupeeStores: "wig_and_toupee_stores"
        case .wiresMoneyOrders: "wires_money_orders"
        case .womensAccessoryAndSpecialtyShops: "womens_accessory_and_specialty_shops"
        case .womensReadyToWearStores: "womens_ready_to_wear_stores"
        case .wreckingAndSalvageYards: "wrecking_and_salvage_yards"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingCardholderAuthorizationControls {
    public enum AllowedCardPresences: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notPresent
        case present
        case other(String)
    }
}

extension Stripe.IssuingCardholderAuthorizationControls {
    public enum AllowedCategories: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case acRefrigerationRepair
        case accountingBookkeepingServices
        case advertisingServices
        case agriculturalCooperative
        case airlinesAirCarriers
        case airportsFlyingFields
        case ambulanceServices
        case amusementParksCarnivals
        case antiqueReproductions
        case antiqueShops
        case aquariums
        case architecturalSurveyingServices
        case artDealersAndGalleries
        case artistsSupplyAndCraftShops
        case autoAndHomeSupplyStores
        case autoBodyRepairShops
        case autoPaintShops
        case autoServiceShops
        case automatedCashDisburse
        case automatedFuelDispensers
        case automobileAssociations
        case automotivePartsAndAccessoriesStores
        case automotiveTireStores
        case bailAndBondPayments
        case bakeries
        case bandsOrchestras
        case barberAndBeautyShops
        case bettingCasinoGambling
        case bicycleShops
        case billiardPoolEstablishments
        case boatDealers
        case boatRentalsAndLeases
        case bookStores
        case booksPeriodicalsAndNewspapers
        case bowlingAlleys
        case busLines
        case businessSecretarialSchools
        case buyingShoppingServices
        case cableSatelliteAndOtherPayTelevisionAndRadio
        case cameraAndPhotographicSupplyStores
        case candyNutAndConfectioneryStores
        case carAndTruckDealersNewUsed
        case carAndTruckDealersUsedOnly
        case carRentalAgencies
        case carWashes
        case carpentryServices
        case carpetUpholsteryCleaning
        case caterers
        case charitableAndSocialServiceOrganizationsFundraising
        case chemicalsAndAlliedProducts
        case childCareServices
        case childrensAndInfantsWearStores
        case chiropodistsPodiatrists
        case chiropractors
        case cigarStoresAndStands
        case civicSocialFraternalAssociations
        case cleaningAndMaintenance
        case clothingRental
        case collegesUniversities
        case commercialEquipment
        case commercialFootwear
        case commercialPhotographyArtAndGraphics
        case commuterTransportAndFerries
        case computerNetworkServices
        case computerProgramming
        case computerRepair
        case computerSoftwareStores
        case computersPeripheralsAndSoftware
        case concreteWorkServices
        case constructionMaterials
        case consultingPublicRelations
        case correspondenceSchools
        case cosmeticStores
        case counselingServices
        case countryClubs
        case courierServices
        case courtCosts
        case creditReportingAgencies
        case cruiseLines
        case dairyProductsStores
        case danceHallStudiosSchools
        case datingEscortServices
        case dentistsOrthodontists
        case departmentStores
        case detectiveAgencies
        case digitalGoodsApplications
        case digitalGoodsGames
        case digitalGoodsLargeVolume
        case digitalGoodsMedia
        case directMarketingCatalogMerchant
        case directMarketingCombinationCatalogAndRetailMerchant
        case directMarketingInboundTelemarketing
        case directMarketingInsuranceServices
        case directMarketingOther
        case directMarketingOutboundTelemarketing
        case directMarketingSubscription
        case directMarketingTravel
        case discountStores
        case doctors
        case doorToDoorSales
        case draperyWindowCoveringAndUpholsteryStores
        case drinkingPlaces
        case drugStoresAndPharmacies
        case drugsDrugProprietariesAndDruggistSundries
        case dryCleaners
        case durableGoods
        case dutyFreeStores
        case eatingPlacesRestaurants
        case educationalServices
        case electricRazorStores
        case electricVehicleCharging
        case electricalPartsAndEquipment
        case electricalServices
        case electronicsRepairShops
        case electronicsStores
        case elementarySecondarySchools
        case emergencyServicesGcasVisaUseOnly
        case employmentTempAgencies
        case equipmentRental
        case exterminatingServices
        case familyClothingStores
        case fastFoodRestaurants
        case financialInstitutions
        case finesGovernmentAdministrativeEntities
        case fireplaceFireplaceScreensAndAccessoriesStores
        case floorCoveringStores
        case florists
        case floristsSuppliesNurseryStockAndFlowers
        case freezerAndLockerMeatProvisioners
        case fuelDealersNonAutomotive
        case funeralServicesCrematories
        case furnitureHomeFurnishingsAndEquipmentStoresExceptAppliances
        case furnitureRepairRefinishing
        case furriersAndFurShops
        case generalServices
        case giftCardNoveltyAndSouvenirShops
        case glassPaintAndWallpaperStores
        case glasswareCrystalStores
        case golfCoursesPublic
        case governmentLicensedHorseDogRacingUsRegionOnly
        case governmentLicensedOnlineCasionsOnlineGamblingUsRegionOnly
        case governmentOwnedLotteriesNonUsRegion
        case governmentOwnedLotteriesUsRegionOnly
        case governmentServices
        case groceryStoresSupermarkets
        case hardwareEquipmentAndSupplies
        case hardwareStores
        case healthAndBeautySpas
        case hearingAidsSalesAndSupplies
        case heatingPlumbingAC
        case hobbyToyAndGameShops
        case homeSupplyWarehouseStores
        case hospitals
        case hotelsMotelsAndResorts
        case householdApplianceStores
        case industrialSupplies
        case informationRetrievalServices
        case insuranceDefault
        case insuranceUnderwritingPremiums
        case intraCompanyPurchases
        case jewelryStoresWatchesClocksAndSilverwareStores
        case landscapingServices
        case laundries
        case laundryCleaningServices
        case legalServicesAttorneys
        case luggageAndLeatherGoodsStores
        case lumberBuildingMaterialsStores
        case manualCashDisburse
        case marinasServiceAndSupplies
        case marketplaces
        case masonryStoneworkAndPlaster
        case massageParlors
        case medicalAndDentalLabs
        case medicalDentalOphthalmicAndHospitalEquipmentAndSupplies
        case medicalServices
        case membershipOrganizations
        case mensAndBoysClothingAndAccessoriesStores
        case mensWomensClothingStores
        case metalServiceCenters
        case miscellaneous
        case miscellaneousApparelAndAccessoryShops
        case miscellaneousAutoDealers
        case miscellaneousBusinessServices
        case miscellaneousFoodStores
        case miscellaneousGeneralMerchandise
        case miscellaneousGeneralServices
        case miscellaneousHomeFurnishingSpecialtyStores
        case miscellaneousPublishingAndPrinting
        case miscellaneousRecreationServices
        case miscellaneousRepairShops
        case miscellaneousSpecialtyRetail
        case mobileHomeDealers
        case motionPictureTheaters
        case motorFreightCarriersAndTrucking
        case motorHomesDealers
        case motorVehicleSuppliesAndNewParts
        case motorcycleShopsAndDealers
        case motorcycleShopsDealers
        case musicStoresMusicalInstrumentsPianosAndSheetMusic
        case newsDealersAndNewsstands
        case nonFiMoneyOrders
        case nonFiStoredValueCardPurchaseLoad
        case nondurableGoods
        case nurseriesLawnAndGardenSupplyStores
        case nursingPersonalCare
        case officeAndCommercialFurniture
        case opticiansEyeglasses
        case optometristsOphthalmologist
        case orthopedicGoodsProstheticDevices
        case osteopaths
        case packageStoresBeerWineAndLiquor
        case paintsVarnishesAndSupplies
        case parkingLotsGarages
        case passengerRailways
        case pawnShops
        case petShopsPetFoodAndSupplies
        case petroleumAndPetroleumProducts
        case photoDeveloping
        case photographicPhotocopyMicrofilmEquipmentAndSupplies
        case photographicStudios
        case pictureVideoProduction
        case pieceGoodsNotionsAndOtherDryGoods
        case plumbingHeatingEquipmentAndSupplies
        case politicalOrganizations
        case postalServicesGovernmentOnly
        case preciousStonesAndMetalsWatchesAndJewelry
        case professionalServices
        case publicWarehousingAndStorage
        case quickCopyReproAndBlueprint
        case railroads
        case realEstateAgentsAndManagersRentals
        case recordStores
        case recreationalVehicleRentals
        case religiousGoodsStores
        case religiousOrganizations
        case roofingSidingSheetMetal
        case secretarialSupportServices
        case securityBrokersDealers
        case serviceStations
        case sewingNeedleworkFabricAndPieceGoodsStores
        case shoeRepairHatCleaning
        case shoeStores
        case smallApplianceRepair
        case snowmobileDealers
        case specialTradeServices
        case specialtyCleaning
        case sportingGoodsStores
        case sportingRecreationCamps
        case sportsAndRidingApparelStores
        case sportsClubsFields
        case stampAndCoinStores
        case stationaryOfficeSuppliesPrintingAndWritingPaper
        case stationeryStoresOfficeAndSchoolSupplyStores
        case swimmingPoolsSales
        case tUiTravelGermany
        case tailorsAlterations
        case taxPaymentsGovernmentAgencies
        case taxPreparationServices
        case taxicabsLimousines
        case telecommunicationEquipmentAndTelephoneSales
        case telecommunicationServices
        case telegraphServices
        case tentAndAwningShops
        case testingLaboratories
        case theatricalTicketAgencies
        case timeshares
        case tireRetreadingAndRepair
        case tollsBridgeFees
        case touristAttractionsAndExhibits
        case towingServices
        case trailerParksCampgrounds
        case transportationServices
        case travelAgenciesTourOperators
        case truckStopIteration
        case truckUtilityTrailerRentals
        case typesettingPlateMakingAndRelatedServices
        case typewriterStores
        case uSFederalGovernmentAgenciesOrDepartments
        case uniformsCommercialClothing
        case usedMerchandiseAndSecondhandStores
        case utilities
        case varietyStores
        case veterinaryServices
        case videoAmusementGameSupplies
        case videoGameArcades
        case videoTapeRentalStores
        case vocationalTradeSchools
        case watchJewelryRepair
        case weldingRepair
        case wholesaleClubs
        case wigAndToupeeStores
        case wiresMoneyOrders
        case womensAccessoryAndSpecialtyShops
        case womensReadyToWearStores
        case wreckingAndSalvageYards
        case other(String)
    }
}

extension Stripe.IssuingCardholderAuthorizationControls {
    public enum BlockedCardPresences: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notPresent
        case present
        case other(String)
    }
}

extension Stripe.IssuingCardholderAuthorizationControls {
    public enum BlockedCategories: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case acRefrigerationRepair
        case accountingBookkeepingServices
        case advertisingServices
        case agriculturalCooperative
        case airlinesAirCarriers
        case airportsFlyingFields
        case ambulanceServices
        case amusementParksCarnivals
        case antiqueReproductions
        case antiqueShops
        case aquariums
        case architecturalSurveyingServices
        case artDealersAndGalleries
        case artistsSupplyAndCraftShops
        case autoAndHomeSupplyStores
        case autoBodyRepairShops
        case autoPaintShops
        case autoServiceShops
        case automatedCashDisburse
        case automatedFuelDispensers
        case automobileAssociations
        case automotivePartsAndAccessoriesStores
        case automotiveTireStores
        case bailAndBondPayments
        case bakeries
        case bandsOrchestras
        case barberAndBeautyShops
        case bettingCasinoGambling
        case bicycleShops
        case billiardPoolEstablishments
        case boatDealers
        case boatRentalsAndLeases
        case bookStores
        case booksPeriodicalsAndNewspapers
        case bowlingAlleys
        case busLines
        case businessSecretarialSchools
        case buyingShoppingServices
        case cableSatelliteAndOtherPayTelevisionAndRadio
        case cameraAndPhotographicSupplyStores
        case candyNutAndConfectioneryStores
        case carAndTruckDealersNewUsed
        case carAndTruckDealersUsedOnly
        case carRentalAgencies
        case carWashes
        case carpentryServices
        case carpetUpholsteryCleaning
        case caterers
        case charitableAndSocialServiceOrganizationsFundraising
        case chemicalsAndAlliedProducts
        case childCareServices
        case childrensAndInfantsWearStores
        case chiropodistsPodiatrists
        case chiropractors
        case cigarStoresAndStands
        case civicSocialFraternalAssociations
        case cleaningAndMaintenance
        case clothingRental
        case collegesUniversities
        case commercialEquipment
        case commercialFootwear
        case commercialPhotographyArtAndGraphics
        case commuterTransportAndFerries
        case computerNetworkServices
        case computerProgramming
        case computerRepair
        case computerSoftwareStores
        case computersPeripheralsAndSoftware
        case concreteWorkServices
        case constructionMaterials
        case consultingPublicRelations
        case correspondenceSchools
        case cosmeticStores
        case counselingServices
        case countryClubs
        case courierServices
        case courtCosts
        case creditReportingAgencies
        case cruiseLines
        case dairyProductsStores
        case danceHallStudiosSchools
        case datingEscortServices
        case dentistsOrthodontists
        case departmentStores
        case detectiveAgencies
        case digitalGoodsApplications
        case digitalGoodsGames
        case digitalGoodsLargeVolume
        case digitalGoodsMedia
        case directMarketingCatalogMerchant
        case directMarketingCombinationCatalogAndRetailMerchant
        case directMarketingInboundTelemarketing
        case directMarketingInsuranceServices
        case directMarketingOther
        case directMarketingOutboundTelemarketing
        case directMarketingSubscription
        case directMarketingTravel
        case discountStores
        case doctors
        case doorToDoorSales
        case draperyWindowCoveringAndUpholsteryStores
        case drinkingPlaces
        case drugStoresAndPharmacies
        case drugsDrugProprietariesAndDruggistSundries
        case dryCleaners
        case durableGoods
        case dutyFreeStores
        case eatingPlacesRestaurants
        case educationalServices
        case electricRazorStores
        case electricVehicleCharging
        case electricalPartsAndEquipment
        case electricalServices
        case electronicsRepairShops
        case electronicsStores
        case elementarySecondarySchools
        case emergencyServicesGcasVisaUseOnly
        case employmentTempAgencies
        case equipmentRental
        case exterminatingServices
        case familyClothingStores
        case fastFoodRestaurants
        case financialInstitutions
        case finesGovernmentAdministrativeEntities
        case fireplaceFireplaceScreensAndAccessoriesStores
        case floorCoveringStores
        case florists
        case floristsSuppliesNurseryStockAndFlowers
        case freezerAndLockerMeatProvisioners
        case fuelDealersNonAutomotive
        case funeralServicesCrematories
        case furnitureHomeFurnishingsAndEquipmentStoresExceptAppliances
        case furnitureRepairRefinishing
        case furriersAndFurShops
        case generalServices
        case giftCardNoveltyAndSouvenirShops
        case glassPaintAndWallpaperStores
        case glasswareCrystalStores
        case golfCoursesPublic
        case governmentLicensedHorseDogRacingUsRegionOnly
        case governmentLicensedOnlineCasionsOnlineGamblingUsRegionOnly
        case governmentOwnedLotteriesNonUsRegion
        case governmentOwnedLotteriesUsRegionOnly
        case governmentServices
        case groceryStoresSupermarkets
        case hardwareEquipmentAndSupplies
        case hardwareStores
        case healthAndBeautySpas
        case hearingAidsSalesAndSupplies
        case heatingPlumbingAC
        case hobbyToyAndGameShops
        case homeSupplyWarehouseStores
        case hospitals
        case hotelsMotelsAndResorts
        case householdApplianceStores
        case industrialSupplies
        case informationRetrievalServices
        case insuranceDefault
        case insuranceUnderwritingPremiums
        case intraCompanyPurchases
        case jewelryStoresWatchesClocksAndSilverwareStores
        case landscapingServices
        case laundries
        case laundryCleaningServices
        case legalServicesAttorneys
        case luggageAndLeatherGoodsStores
        case lumberBuildingMaterialsStores
        case manualCashDisburse
        case marinasServiceAndSupplies
        case marketplaces
        case masonryStoneworkAndPlaster
        case massageParlors
        case medicalAndDentalLabs
        case medicalDentalOphthalmicAndHospitalEquipmentAndSupplies
        case medicalServices
        case membershipOrganizations
        case mensAndBoysClothingAndAccessoriesStores
        case mensWomensClothingStores
        case metalServiceCenters
        case miscellaneous
        case miscellaneousApparelAndAccessoryShops
        case miscellaneousAutoDealers
        case miscellaneousBusinessServices
        case miscellaneousFoodStores
        case miscellaneousGeneralMerchandise
        case miscellaneousGeneralServices
        case miscellaneousHomeFurnishingSpecialtyStores
        case miscellaneousPublishingAndPrinting
        case miscellaneousRecreationServices
        case miscellaneousRepairShops
        case miscellaneousSpecialtyRetail
        case mobileHomeDealers
        case motionPictureTheaters
        case motorFreightCarriersAndTrucking
        case motorHomesDealers
        case motorVehicleSuppliesAndNewParts
        case motorcycleShopsAndDealers
        case motorcycleShopsDealers
        case musicStoresMusicalInstrumentsPianosAndSheetMusic
        case newsDealersAndNewsstands
        case nonFiMoneyOrders
        case nonFiStoredValueCardPurchaseLoad
        case nondurableGoods
        case nurseriesLawnAndGardenSupplyStores
        case nursingPersonalCare
        case officeAndCommercialFurniture
        case opticiansEyeglasses
        case optometristsOphthalmologist
        case orthopedicGoodsProstheticDevices
        case osteopaths
        case packageStoresBeerWineAndLiquor
        case paintsVarnishesAndSupplies
        case parkingLotsGarages
        case passengerRailways
        case pawnShops
        case petShopsPetFoodAndSupplies
        case petroleumAndPetroleumProducts
        case photoDeveloping
        case photographicPhotocopyMicrofilmEquipmentAndSupplies
        case photographicStudios
        case pictureVideoProduction
        case pieceGoodsNotionsAndOtherDryGoods
        case plumbingHeatingEquipmentAndSupplies
        case politicalOrganizations
        case postalServicesGovernmentOnly
        case preciousStonesAndMetalsWatchesAndJewelry
        case professionalServices
        case publicWarehousingAndStorage
        case quickCopyReproAndBlueprint
        case railroads
        case realEstateAgentsAndManagersRentals
        case recordStores
        case recreationalVehicleRentals
        case religiousGoodsStores
        case religiousOrganizations
        case roofingSidingSheetMetal
        case secretarialSupportServices
        case securityBrokersDealers
        case serviceStations
        case sewingNeedleworkFabricAndPieceGoodsStores
        case shoeRepairHatCleaning
        case shoeStores
        case smallApplianceRepair
        case snowmobileDealers
        case specialTradeServices
        case specialtyCleaning
        case sportingGoodsStores
        case sportingRecreationCamps
        case sportsAndRidingApparelStores
        case sportsClubsFields
        case stampAndCoinStores
        case stationaryOfficeSuppliesPrintingAndWritingPaper
        case stationeryStoresOfficeAndSchoolSupplyStores
        case swimmingPoolsSales
        case tUiTravelGermany
        case tailorsAlterations
        case taxPaymentsGovernmentAgencies
        case taxPreparationServices
        case taxicabsLimousines
        case telecommunicationEquipmentAndTelephoneSales
        case telecommunicationServices
        case telegraphServices
        case tentAndAwningShops
        case testingLaboratories
        case theatricalTicketAgencies
        case timeshares
        case tireRetreadingAndRepair
        case tollsBridgeFees
        case touristAttractionsAndExhibits
        case towingServices
        case trailerParksCampgrounds
        case transportationServices
        case travelAgenciesTourOperators
        case truckStopIteration
        case truckUtilityTrailerRentals
        case typesettingPlateMakingAndRelatedServices
        case typewriterStores
        case uSFederalGovernmentAgenciesOrDepartments
        case uniformsCommercialClothing
        case usedMerchandiseAndSecondhandStores
        case utilities
        case varietyStores
        case veterinaryServices
        case videoAmusementGameSupplies
        case videoGameArcades
        case videoTapeRentalStores
        case vocationalTradeSchools
        case watchJewelryRepair
        case weldingRepair
        case wholesaleClubs
        case wigAndToupeeStores
        case wiresMoneyOrders
        case womensAccessoryAndSpecialtyShops
        case womensReadyToWearStores
        case wreckingAndSalvageYards
        case other(String)
    }
}
