#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Stripe_Contracts_8
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("StripeContracts8.Tax.Associations.Find.Get.route", expected: 2) { Benchmark.consume(StripeContracts8.Tax.Associations.Find.Get.route) }
            Self.record("StripeContracts8.Tax.Calculations.LineItems.List.route", expected: 3) { Benchmark.consume(StripeContracts8.Tax.Calculations.LineItems.List.route) }
            Self.record("StripeContracts8.Tax.Calculations.Create.route", expected: 2) { Benchmark.consume(StripeContracts8.Tax.Calculations.Create.route) }
            Self.record("StripeContracts8.Tax.Calculations.Get.route", expected: 2) { Benchmark.consume(StripeContracts8.Tax.Calculations.Get.route) }
            Self.record("StripeContracts8.Tax.Locations.List.route", expected: 2) { Benchmark.consume(StripeContracts8.Tax.Locations.List.route) }
            Self.record("StripeContracts8.Tax.Locations.Create.route", expected: 2) { Benchmark.consume(StripeContracts8.Tax.Locations.Create.route) }
            Self.record("StripeContracts8.Tax.Locations.Get.route", expected: 2) { Benchmark.consume(StripeContracts8.Tax.Locations.Get.route) }
            Self.record("StripeContracts8.Tax.Registrations.List.route", expected: 2) { Benchmark.consume(StripeContracts8.Tax.Registrations.List.route) }
            Self.record("StripeContracts8.Tax.Registrations.Create.route", expected: 2) { Benchmark.consume(StripeContracts8.Tax.Registrations.Create.route) }
            Self.record("StripeContracts8.Tax.Registrations.Get.route", expected: 2) { Benchmark.consume(StripeContracts8.Tax.Registrations.Get.route) }
            Self.record("StripeContracts8.Tax.Registrations.Update.route", expected: 2) { Benchmark.consume(StripeContracts8.Tax.Registrations.Update.route) }
            Self.record("StripeContracts8.Tax.Settings.Get.route", expected: 2) { Benchmark.consume(StripeContracts8.Tax.Settings.Get.route) }
            Self.record("StripeContracts8.Tax.Settings.Update.route", expected: 2) { Benchmark.consume(StripeContracts8.Tax.Settings.Update.route) }
            Self.record("StripeContracts8.Tax.Transactions.CreateFromCalculation.Create.route", expected: 3) {
                Benchmark.consume(StripeContracts8.Tax.Transactions.CreateFromCalculation.Create.route)
            }
            Self.record("StripeContracts8.Tax.Transactions.CreateReversal.Create.route", expected: 2) { Benchmark.consume(StripeContracts8.Tax.Transactions.CreateReversal.Create.route) }
            Self.record("StripeContracts8.Tax.Transactions.LineItems.List.route", expected: 3) { Benchmark.consume(StripeContracts8.Tax.Transactions.LineItems.List.route) }
            Self.record("StripeContracts8.Tax.Transactions.Get.route", expected: 2) { Benchmark.consume(StripeContracts8.Tax.Transactions.Get.route) }
            Self.record("StripeContracts8.TaxCodes.List.route", expected: 2) { Benchmark.consume(StripeContracts8.TaxCodes.List.route) }
            Self.record("StripeContracts8.TaxCodes.Get.route", expected: 2) { Benchmark.consume(StripeContracts8.TaxCodes.Get.route) }
            Self.record("StripeContracts8.TaxIds.List.route", expected: 2) { Benchmark.consume(StripeContracts8.TaxIds.List.route) }
            Self.record("StripeContracts8.TaxIds.Create.route", expected: 2) { Benchmark.consume(StripeContracts8.TaxIds.Create.route) }
            Self.record("StripeContracts8.TaxIds.Get.route", expected: 2) { Benchmark.consume(StripeContracts8.TaxIds.Get.route) }
            Self.record("StripeContracts8.TaxIds.Delete.route", expected: 2) { Benchmark.consume(StripeContracts8.TaxIds.Delete.route) }
            Self.record("StripeContracts8.TaxRates.List.route", expected: 2) { Benchmark.consume(StripeContracts8.TaxRates.List.route) }
            Self.record("StripeContracts8.TaxRates.Create.route", expected: 2) { Benchmark.consume(StripeContracts8.TaxRates.Create.route) }
            Self.record("StripeContracts8.TaxRates.Get.route", expected: 2) { Benchmark.consume(StripeContracts8.TaxRates.Get.route) }
            Self.record("StripeContracts8.TaxRates.Update.route", expected: 2) { Benchmark.consume(StripeContracts8.TaxRates.Update.route) }
            Self.record("StripeContracts8.Terminal.Configurations.List.route", expected: 2) { Benchmark.consume(StripeContracts8.Terminal.Configurations.List.route) }
            Self.record("StripeContracts8.Terminal.Configurations.Create.route", expected: 2) { Benchmark.consume(StripeContracts8.Terminal.Configurations.Create.route) }
            Self.record("StripeContracts8.Terminal.Configurations.Get.route", expected: 2) { Benchmark.consume(StripeContracts8.Terminal.Configurations.Get.route) }
            Self.record("StripeContracts8.Terminal.Configurations.Update.route", expected: 2) { Benchmark.consume(StripeContracts8.Terminal.Configurations.Update.route) }
            Self.record("StripeContracts8.Terminal.Configurations.Delete.route", expected: 2) { Benchmark.consume(StripeContracts8.Terminal.Configurations.Delete.route) }
            Self.record("StripeContracts8.Terminal.ConnectionTokens.Create.route", expected: 3) { Benchmark.consume(StripeContracts8.Terminal.ConnectionTokens.Create.route) }
            Self.record("StripeContracts8.Terminal.DeployPlans.List.route", expected: 2) { Benchmark.consume(StripeContracts8.Terminal.DeployPlans.List.route) }
            Self.record("StripeContracts8.Terminal.DeployPlans.Create.route", expected: 2) { Benchmark.consume(StripeContracts8.Terminal.DeployPlans.Create.route) }
            Self.record("StripeContracts8.Terminal.DeployPlans.Get.route", expected: 2) { Benchmark.consume(StripeContracts8.Terminal.DeployPlans.Get.route) }
            Self.record("StripeContracts8.Terminal.DeployPlans.Activate.route", expected: 3) { Benchmark.consume(StripeContracts8.Terminal.DeployPlans.Activate.route) }
            Self.record("StripeContracts8.Terminal.DeployPlans.Advance.route", expected: 3) { Benchmark.consume(StripeContracts8.Terminal.DeployPlans.Advance.route) }
            Self.record("StripeContracts8.Terminal.DeployPlans.Pause.route", expected: 3) { Benchmark.consume(StripeContracts8.Terminal.DeployPlans.Pause.route) }
            Self.record("StripeContracts8.Terminal.DeviceAssetVersions.List.route", expected: 3) { Benchmark.consume(StripeContracts8.Terminal.DeviceAssetVersions.List.route) }
            Self.record("StripeContracts8.Terminal.DeviceAssetVersions.Create.route", expected: 3) { Benchmark.consume(StripeContracts8.Terminal.DeviceAssetVersions.Create.route) }
            Self.record("StripeContracts8.Terminal.DeviceAssetVersions.Get.route", expected: 3) { Benchmark.consume(StripeContracts8.Terminal.DeviceAssetVersions.Get.route) }
            Self.record("StripeContracts8.Terminal.DeviceAssetVersions.Update.route", expected: 3) { Benchmark.consume(StripeContracts8.Terminal.DeviceAssetVersions.Update.route) }
            Self.record("StripeContracts8.Terminal.DeviceAssetVersions.Archive.route", expected: 4) { Benchmark.consume(StripeContracts8.Terminal.DeviceAssetVersions.Archive.route) }
            Self.record("StripeContracts8.Terminal.DeviceAssetVersions.Unarchive.route", expected: 4) { Benchmark.consume(StripeContracts8.Terminal.DeviceAssetVersions.Unarchive.route) }
            Self.record("StripeContracts8.Terminal.DeviceAssets.List.route", expected: 2) { Benchmark.consume(StripeContracts8.Terminal.DeviceAssets.List.route) }
            Self.record("StripeContracts8.Terminal.DeviceAssets.Create.route", expected: 2) { Benchmark.consume(StripeContracts8.Terminal.DeviceAssets.Create.route) }
            Self.record("StripeContracts8.Terminal.DeviceAssets.Get.route", expected: 2) { Benchmark.consume(StripeContracts8.Terminal.DeviceAssets.Get.route) }
            Self.record("StripeContracts8.Terminal.DeviceAssets.Archive.route", expected: 3) { Benchmark.consume(StripeContracts8.Terminal.DeviceAssets.Archive.route) }
            Self.record("StripeContracts8.Terminal.DeviceAssets.Unarchive.route", expected: 3) { Benchmark.consume(StripeContracts8.Terminal.DeviceAssets.Unarchive.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("StripeContracts8.Terminal.DeviceDeployGroups.List.route", expected: 3) { Benchmark.consume(StripeContracts8.Terminal.DeviceDeployGroups.List.route) }
            Self.record("StripeContracts8.Terminal.DeviceDeployGroups.Create.route", expected: 3) { Benchmark.consume(StripeContracts8.Terminal.DeviceDeployGroups.Create.route) }
            Self.record("StripeContracts8.Terminal.DeviceDeployGroups.Get.route", expected: 3) { Benchmark.consume(StripeContracts8.Terminal.DeviceDeployGroups.Get.route) }
            Self.record("StripeContracts8.Terminal.DeviceDeployGroups.Update.route", expected: 3) { Benchmark.consume(StripeContracts8.Terminal.DeviceDeployGroups.Update.route) }
            Self.record("StripeContracts8.Terminal.DeviceDeployGroups.Delete.route", expected: 3) { Benchmark.consume(StripeContracts8.Terminal.DeviceDeployGroups.Delete.route) }
            Self.record("StripeContracts8.Terminal.Locations.List.route", expected: 2) { Benchmark.consume(StripeContracts8.Terminal.Locations.List.route) }
            Self.record("StripeContracts8.Terminal.Locations.Create.route", expected: 2) { Benchmark.consume(StripeContracts8.Terminal.Locations.Create.route) }
            Self.record("StripeContracts8.Terminal.Locations.Get.route", expected: 2) { Benchmark.consume(StripeContracts8.Terminal.Locations.Get.route) }
            Self.record("StripeContracts8.Terminal.Locations.Update.route", expected: 2) { Benchmark.consume(StripeContracts8.Terminal.Locations.Update.route) }
            Self.record("StripeContracts8.Terminal.Locations.Delete.route", expected: 2) { Benchmark.consume(StripeContracts8.Terminal.Locations.Delete.route) }
            Self.record("StripeContracts8.Terminal.OnboardingLinks.Create.route", expected: 3) { Benchmark.consume(StripeContracts8.Terminal.OnboardingLinks.Create.route) }
            Self.record("StripeContracts8.Terminal.Readers.List.route", expected: 2) { Benchmark.consume(StripeContracts8.Terminal.Readers.List.route) }
            Self.record("StripeContracts8.Terminal.Readers.Create.route", expected: 2) { Benchmark.consume(StripeContracts8.Terminal.Readers.Create.route) }
            Self.record("StripeContracts8.Terminal.Readers.Get.route", expected: 2) { Benchmark.consume(StripeContracts8.Terminal.Readers.Get.route) }
            Self.record("StripeContracts8.Terminal.Readers.Update.route", expected: 2) { Benchmark.consume(StripeContracts8.Terminal.Readers.Update.route) }
            Self.record("StripeContracts8.Terminal.Readers.Delete.route", expected: 2) { Benchmark.consume(StripeContracts8.Terminal.Readers.Delete.route) }
            Self.record("StripeContracts8.Terminal.Readers.CancelAction.route", expected: 3) { Benchmark.consume(StripeContracts8.Terminal.Readers.CancelAction.route) }
            Self.record("StripeContracts8.Terminal.Readers.CollectInputs.route", expected: 3) { Benchmark.consume(StripeContracts8.Terminal.Readers.CollectInputs.route) }
            Self.record("StripeContracts8.Terminal.Readers.CollectPaymentMethod.route", expected: 3) { Benchmark.consume(StripeContracts8.Terminal.Readers.CollectPaymentMethod.route) }
            Self.record("StripeContracts8.Terminal.Readers.ConfirmPaymentIntent.route", expected: 3) { Benchmark.consume(StripeContracts8.Terminal.Readers.ConfirmPaymentIntent.route) }
            Self.record("StripeContracts8.Terminal.Readers.ProcessPaymentIntent.route", expected: 3) { Benchmark.consume(StripeContracts8.Terminal.Readers.ProcessPaymentIntent.route) }
            Self.record("StripeContracts8.Terminal.Readers.ProcessSetupIntent.route", expected: 3) { Benchmark.consume(StripeContracts8.Terminal.Readers.ProcessSetupIntent.route) }
            Self.record("StripeContracts8.Terminal.Readers.RefundPayment.route", expected: 3) { Benchmark.consume(StripeContracts8.Terminal.Readers.RefundPayment.route) }
            Self.record("StripeContracts8.Terminal.Readers.SetReaderDisplay.route", expected: 3) { Benchmark.consume(StripeContracts8.Terminal.Readers.SetReaderDisplay.route) }
            Self.record("StripeContracts8.Terminal.Refunds.Create.route", expected: 2) { Benchmark.consume(StripeContracts8.Terminal.Refunds.Create.route) }
        }
    }
#endif
