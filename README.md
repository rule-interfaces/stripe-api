# stripe-api

An unofficial interface for the Stripe API. Not affiliated with or endorsed by Stripe.

Use this package when a program takes payments through Stripe and sends its requests over http-client.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/stripe-api", branch: "main")`
- `.product(name: "Stripe", package: "stripe-api")`
- `.product(name: "Stripe HTTP Client", package: "stripe-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Stripe Test Support", package: "stripe-api")`
- `.product(name: "Stripe Licensing", package: "stripe-api")`, which needs `traits: ["Licensing"]` on the `.package` line
- `.product(name: "Stripe JS", package: "stripe-api")`, which needs `traits: ["JS"]` on the `.package` line
- `.product(name: "Stripe Traffic", package: "stripe-api")`, which needs `traits: ["Traffic"]` on the `.package` line

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Stripe` (library)
- `Stripe HTTP Client` (library)
- `Stripe Test Support` (library)
- `Stripe Licensing` (library)
- `Stripe JS` (library)
- `Stripe Traffic` (library)

## Traits

- `HTTPClient`
- `Licensing`
- `Shop`
- `JS`
- `Traffic`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Stripe

- `Stripe.Event.Kind` (enum)
- `Stripe.Mode` (enum)
- `Stripe.Path.AccountStep` (struct)
- `Stripe.Path.AccountStep.BankAccount` (struct)
- `Stripe.Path.AccountStep.BankAccounts` (struct)
- `Stripe.Path.AccountStep.Capabilities` (struct)
- `Stripe.Path.AccountStep.Capability` (struct)
- `Stripe.Path.AccountStep.ExternalAccount` (struct)
- `Stripe.Path.AccountStep.ExternalAccounts` (struct)
- `Stripe.Path.AccountStep.People` (struct)
- `Stripe.Path.AccountStep.People.Item` (struct)
- `Stripe.Path.AccountStep.Persons` (struct)
- `Stripe.Path.AccountStep.Persons.Item` (struct)
- `Stripe.Path.ApplicationFee` (struct)
- `Stripe.Path.ApplicationFee.Refunds` (struct)
- `Stripe.Path.ApplicationFee.Refunds.Item` (struct)
- `Stripe.Path.BalanceTransaction` (struct)
- `Stripe.Path.Charge` (struct)
- `Stripe.Path.Charge.Dispute` (struct)
- `Stripe.Path.Charge.Dispute.Close` (struct)
- `Stripe.Path.Charge.Refund` (struct)
- `Stripe.Path.Charge.Refunds` (struct)
- `Stripe.Path.Configuration` (struct)
- `Stripe.Path.ConfirmationToken` (struct)
- `Stripe.Path.Country` (struct)
- `Stripe.Path.Coupon` (struct)
- `Stripe.Path.CreditNote` (struct)
- `Stripe.Path.CreditNote.Lines` (struct)
- `Stripe.Path.Customer` (struct)
- `Stripe.Path.Customer.BalanceTransaction` (struct)
- `Stripe.Path.Customer.BalanceTransactions` (struct)
- `Stripe.Path.Customer.BankAccount` (struct)
- `Stripe.Path.Customer.BankAccounts` (struct)
- `Stripe.Path.Customer.Card` (struct)
- `Stripe.Path.Customer.Cards` (struct)
- `Stripe.Path.Customer.CashBalance` (struct)
- `Stripe.Path.Customer.CashBalanceTransaction` (struct)
- `Stripe.Path.Customer.CashBalanceTransactions` (struct)
- `Stripe.Path.Customer.Discount` (struct)
- `Stripe.Path.Customer.PaymentMethod` (struct)
- `Stripe.Path.Customer.PaymentMethods` (struct)
- `Stripe.Path.Customer.Source` (struct)
- `Stripe.Path.Customer.Sources` (struct)
- `Stripe.Path.Customer.Subscription` (struct)
- `Stripe.Path.Customer.Subscription.Discount` (struct)
- `Stripe.Path.Customer.Subscriptions` (struct)
- `Stripe.Path.Customer.TaxId` (struct)
- `Stripe.Path.Customer.TaxIds` (struct)
- `Stripe.Path.Dispute` (struct)
- `Stripe.Path.Event` (struct)
- `Stripe.Path.ExternalAccount` (struct)
- `Stripe.Path.File` (struct)
- `Stripe.Path.Invoice` (struct)
- `Stripe.Path.Invoice.LineItem` (struct)
- `Stripe.Path.Invoice.Lines` (struct)
- `Stripe.Path.InvoicePayment` (struct)
- `Stripe.Path.Invoiceitem` (struct)
- `Stripe.Path.Item` (struct)
- `Stripe.Path.Link` (struct)
- `Stripe.Path.LinkedAccount` (struct)
- `Stripe.Path.LinkedAccount.Owners` (struct)
- `Stripe.Path.Mandate` (struct)
- `Stripe.Path.PaymentAttemptRecord` (struct)
- `Stripe.Path.PaymentIntent` (struct)
- `Stripe.Path.PaymentIntent.AmountDetailsLineItems` (struct)
- `Stripe.Path.PaymentLink` (struct)
- `Stripe.Path.PaymentLink.LineItems` (struct)
- `Stripe.Path.PaymentMethod` (struct)
- `Stripe.Path.PaymentMethodDomain` (struct)
- `Stripe.Path.PaymentRecord` (struct)
- `Stripe.Path.Payout` (struct)
- `Stripe.Path.Plan` (struct)
- `Stripe.Path.Price` (struct)
- `Stripe.Path.Product` (struct)
- `Stripe.Path.Product.Feature` (struct)
- `Stripe.Path.Product.Features` (struct)
- `Stripe.Path.PromotionCode` (struct)
- `Stripe.Path.Quote` (struct)
- `Stripe.Path.Quote.ComputedUpfrontLineItems` (struct)
- `Stripe.Path.Quote.LineItems` (struct)
- `Stripe.Path.Quote.Pdf` (struct)
- `Stripe.Path.Rate` (struct)
- `Stripe.Path.Refund` (struct)
- `Stripe.Path.Review` (struct)
- `Stripe.Path.Schedule` (struct)
- `Stripe.Path.Session` (struct)
- `Stripe.Path.SetupIntent` (struct)
- `Stripe.Path.ShippingRateToken` (struct)
- `Stripe.Path.Source` (struct)
- `Stripe.Path.Source.MandateNotification` (struct)
- `Stripe.Path.Source.MandateNotifications` (struct)
- `Stripe.Path.Source.SourceTransaction` (struct)
- `Stripe.Path.Source.SourceTransactions` (struct)
- `Stripe.Path.Subscription` (struct)
- `Stripe.Path.Subscription.Discount` (struct)
- `Stripe.Path.TaxCode` (struct)
- `Stripe.Path.TaxId` (struct)
- `Stripe.Path.TaxRate` (struct)
- `Stripe.Path.Template` (struct)
- `Stripe.Path.TestHelpers.Customer` (struct)
- `Stripe.Path.TestHelpers.Refund` (struct)
- `Stripe.Path.TestHelpers.TestClock` (struct)
- `Stripe.Path.TestHelpers.Treasury.OutboundTransfer` (struct)
- `Stripe.Path.ThreeDSecure` (struct)
- `Stripe.Path.ThreeDSecure.Authentication` (struct)
- `Stripe.Path.ThreeDSecure.Authentications` (struct)
- `Stripe.Path.Token` (struct)
- `Stripe.Path.Tokens` (struct)
- `Stripe.Path.Topup` (struct)
- `Stripe.Path.Topups` (struct)
- `Stripe.Path.Transfer` (struct)
- `Stripe.Path.Transfer.Reversal` (struct)
- `Stripe.Path.Transfer.Reversals` (struct)
- `Stripe.Path.Transfers` (struct)
- `Stripe.Path.Treasury` (struct)
- `Stripe.Path.Treasury.CreditReversal` (struct)
- `Stripe.Path.Treasury.CreditReversals` (struct)
- `Stripe.Path.Treasury.DebitReversal` (struct)
- `Stripe.Path.Treasury.DebitReversals` (struct)
- `Stripe.Path.Treasury.FinancialAccount` (struct)
- `Stripe.Path.Treasury.FinancialAccount.Features` (struct)
- `Stripe.Path.Treasury.FinancialAccounts` (struct)
- `Stripe.Path.Treasury.InboundTransfer` (struct)
- `Stripe.Path.Treasury.InboundTransfers` (struct)
- `Stripe.Path.Treasury.OutboundPayment` (struct)
- `Stripe.Path.Treasury.OutboundPayments` (struct)
- `Stripe.Path.Treasury.OutboundTransfer` (struct)
- `Stripe.Path.Treasury.OutboundTransfers` (struct)
- `Stripe.Path.Treasury.ReceivedCredit` (struct)
- `Stripe.Path.Treasury.ReceivedCredits` (struct)
- `Stripe.Path.Treasury.ReceivedDebit` (struct)
- `Stripe.Path.Treasury.ReceivedDebits` (struct)
- `Stripe.Path.Treasury.Transaction` (struct)
- `Stripe.Path.Treasury.TransactionEntries` (struct)
- `Stripe.Path.Treasury.TransactionEntry` (struct)
- `Stripe.Path.Treasury.Transactions` (struct)
- `Stripe.Path.V2` (struct)
- `Stripe.Path.V2.Billing` (struct)
- `Stripe.Path.V2.Billing.MeterEventAdjustments` (struct)
- `Stripe.Path.V2.Billing.MeterEventSession` (struct)
- `Stripe.Path.V2.Billing.MeterEventStream` (struct)
- `Stripe.Path.V2.Billing.MeterEvents` (struct)
- `Stripe.Path.V2.Commerce` (struct)
- `Stripe.Path.V2.Commerce.ProductCatalog` (struct)
- `Stripe.Path.V2.Commerce.ProductCatalog.Import` (struct)
- `Stripe.Path.V2.Commerce.ProductCatalog.Imports` (struct)
- `Stripe.Path.V2.Core` (struct)
- `Stripe.Path.V2.Core.Account` (struct)
- `Stripe.Path.V2.Core.Account.Person` (struct)
- `Stripe.Path.V2.Core.Account.PersonToken` (struct)
- `Stripe.Path.V2.Core.Account.PersonTokens` (struct)
- `Stripe.Path.V2.Core.Account.Persons` (struct)
- `Stripe.Path.V2.Core.AccountLinks` (struct)
- `Stripe.Path.V2.Core.AccountToken` (struct)
- `Stripe.Path.V2.Core.AccountTokens` (struct)
- `Stripe.Path.V2.Core.Accounts` (struct)
- `Stripe.Path.V2.Core.ClaimableSandbox` (struct)
- `Stripe.Path.V2.Core.ClaimableSandboxes` (struct)
- `Stripe.Path.V2.Core.Event` (struct)
- `Stripe.Path.V2.Core.EventDestination` (struct)
- `Stripe.Path.V2.Core.EventDestinations` (struct)
- `Stripe.Path.V2.Core.Events` (struct)
- `Stripe.Path.V2.Core.Vault` (struct)
- `Stripe.Path.V2.Core.Vault.GbBankAccount` (struct)
- `Stripe.Path.V2.Core.Vault.GbBankAccounts` (struct)
- `Stripe.Path.V2.Core.Vault.UsBankAccount` (struct)
- `Stripe.Path.V2.Core.Vault.UsBankAccounts` (struct)
- `Stripe.Path.V2.MoneyManagement` (struct)
- `Stripe.Path.V2.MoneyManagement.Adjustment` (struct)
- `Stripe.Path.V2.MoneyManagement.Adjustments` (struct)
- `Stripe.Path.V2.MoneyManagement.FinancialAccount` (struct)
- `Stripe.Path.V2.MoneyManagement.FinancialAccounts` (struct)
- `Stripe.Path.V2.MoneyManagement.FinancialAddress` (struct)
- `Stripe.Path.V2.MoneyManagement.FinancialAddresses` (struct)
- `Stripe.Path.V2.MoneyManagement.InboundTransfer` (struct)
- `Stripe.Path.V2.MoneyManagement.InboundTransfers` (struct)
- `Stripe.Path.V2.MoneyManagement.OutboundPayment` (struct)
- `Stripe.Path.V2.MoneyManagement.OutboundPayments` (struct)
- `Stripe.Path.V2.MoneyManagement.OutboundSetupIntent` (struct)
- `Stripe.Path.V2.MoneyManagement.OutboundSetupIntents` (struct)
- `Stripe.Path.V2.MoneyManagement.PayoutIntent` (struct)
- `Stripe.Path.V2.MoneyManagement.PayoutIntents` (struct)
- `Stripe.Path.V2.MoneyManagement.PayoutMethod` (struct)
- `Stripe.Path.V2.MoneyManagement.PayoutMethods` (struct)
- `Stripe.Path.V2.MoneyManagement.PayoutMethodsBankAccountSpec` (struct)
- `Stripe.Path.V2.MoneyManagement.ReceivedCredit` (struct)
- `Stripe.Path.V2.MoneyManagement.ReceivedCredits` (struct)
- `Stripe.Path.V2.MoneyManagement.RecipientVerification` (struct)
- `Stripe.Path.V2.MoneyManagement.RecipientVerifications` (struct)
- `Stripe.Path.V2.MoneyManagement.TestHelpers` (struct)
- `Stripe.Path.V2.MoneyManagement.TestHelpers.FinancialAddress` (struct)
- `Stripe.Path.V2.MoneyManagement.TestHelpers.FinancialAddresses` (struct)
- `Stripe.Path.V2.MoneyManagement.Transaction` (struct)
- `Stripe.Path.V2.MoneyManagement.TransactionEntries` (struct)
- `Stripe.Path.V2.MoneyManagement.TransactionEntry` (struct)
- `Stripe.Path.V2.MoneyManagement.Transactions` (struct)
- `Stripe.Path.V2.Signals` (struct)
- `Stripe.Path.V2.Signals.AccountActivities` (struct)
- `Stripe.Path.V2.Signals.AccountActivity` (struct)
- `Stripe.Path.V2.Signals.AccountEvaluation` (struct)
- `Stripe.Path.V2.Signals.AccountEvaluations` (struct)
- `Stripe.Path.V2.Signals.AccountSignal` (struct)
- `Stripe.Path.V2.Signals.AccountSignals` (struct)
- `Stripe.Path.V2.TestHelpers` (struct)
- `Stripe.Path.V2.TestHelpers.MoneyManagement` (struct)
- `Stripe.Path.V2.TestHelpers.MoneyManagement.RecipientVerifications` (struct)
- `Stripe.Path.WebhookEndpoint` (struct)
- `Stripe.Path.WebhookEndpoints` (struct)
- `Stripe.Subscription.Period` (struct)
- `Stripe.Version` (struct)
- `Stripe.Webhook` (struct)
- `Stripe.Webhook.Failure` (enum)
- `Stripe.Webhook.Interface` (protocol)
- `Stripe.Webhook.Signature` (struct)

### Stripe_Calls_1

- `323` (generated declarations)

### Stripe_Contracts_1

- `977` (generated declarations)

### Stripe_Contracts_10

- `18` (generated declarations)

### Stripe_Contracts_11

- `9` (generated declarations)

### Stripe_Contracts_2

- `903` (generated declarations)

### Stripe_Contracts_3

- `1027` (generated declarations)

### Stripe_Contracts_4

- `654` (generated declarations)

### Stripe_Contracts_5

- `1186` (generated declarations)

### Stripe_Contracts_6

- `1054` (generated declarations)

### Stripe_Contracts_7

- `949` (generated declarations)

### Stripe_Contracts_8

- `791` (generated declarations)

### Stripe_Contracts_9

- `783` (generated declarations)

### Stripe_JS

- `Stripe.JS` (enum)
- `Stripe.JS.Card` (struct)
- `Stripe.JS.Card.Answer` (enum)
- `Stripe.JS.Card.Form` (struct)
- `Stripe.JS.Card.Hook` (enum)
- `Stripe.JS.Card.Mode` (enum)
- `Stripe.JS.Card.Script` (enum)
- `Stripe.JS.Element` (struct)

### Stripe_Test_Support

- `Stripe.Example` (enum)
- `Stripe.Example.Kind` (enum)
- `StripeContracts.API.Laws` (enum)

### Stripe_Traffic

- `Stripe.Sales` (struct)

### Stripe_Types

- `144` (generated declarations)

### Stripe_Types_1

- `703` (generated declarations)

### Stripe_Types_2

- `683` (generated declarations)

### Stripe_Types_3

- `538` (generated declarations)

### Stripe_Types_4

- `568` (generated declarations)

### Stripe_Types_5

- `505` (generated declarations)

### Stripe_Types_6

- `248` (generated declarations)

### Stripe_Types_7

- `384` (generated declarations)

## Operations

### `Stripe.Webhook`

- `deliver(_:signature:)`: `POST /webhook`

### `StripeContracts1.V2.Billing.MeterEventAdjustments`

- `create(_:_:)`: `POST /v2/billing/meter_event_adjustments`

### `StripeContracts1.V2.Billing.MeterEventSession`

- `create(_:)`: `POST /v2/billing/meter_event_session`

### `StripeContracts1.V2.Billing.MeterEventStream`

- `create(_:_:)`: `POST https://meter-events.stripe.com/v2/billing/meter_event_stream`

### `StripeContracts1.V2.Billing.MeterEvents`

- `create(_:_:)`: `POST /v2/billing/meter_events`

### `StripeContracts1.V2.Commerce.ProductCatalog.Imports`

- `list(_:)`: `GET /v2/commerce/product_catalog/imports`
- `create(_:_:)`: `POST /v2/commerce/product_catalog/imports`
- `get(id:)`: `GET /v2/commerce/product_catalog/imports/{id}`

### `StripeContracts1.V2.Core.AccountLinks`

- `create(_:_:)`: `POST /v2/core/account_links`

### `StripeContracts1.V2.Core.AccountTokens`

- `create(_:_:)`: `POST /v2/core/account_tokens`
- `get(id:)`: `GET /v2/core/account_tokens/{id}`

### `StripeContracts1.V2.Core.Accounts`

- `list(_:)`: `GET /v2/core/accounts`
- `create(_:_:)`: `POST /v2/core/accounts`
- `get(accountId:_:)`: `GET /v2/core/accounts/{accountId}`
- `update(accountId:_:_:)`: `POST /v2/core/accounts/{accountId}`
- `close(accountId:_:_:)`: `POST /v2/core/accounts/{accountId}/close`
- `reject(accountId:_:_:)`: `POST /v2/core/accounts/{accountId}/reject`
- `unreject(accountId:_:_:)`: `POST /v2/core/accounts/{accountId}/unreject`

### `StripeContracts1.V2.Core.Accounts.PersonTokens`

- `create(accountId:_:_:)`: `POST /v2/core/accounts/{accountId}/person_tokens`
- `get(accountId:id:)`: `GET /v2/core/accounts/{accountId}/person_tokens/{id}`

### `StripeContracts1.V2.Core.Accounts.Persons`

- `list(accountId:_:)`: `GET /v2/core/accounts/{accountId}/persons`
- `create(accountId:_:_:)`: `POST /v2/core/accounts/{accountId}/persons`
- `get(accountId:id:)`: `GET /v2/core/accounts/{accountId}/persons/{id}`
- `update(accountId:id:_:_:)`: `POST /v2/core/accounts/{accountId}/persons/{id}`
- `delete(accountId:id:_:)`: `DELETE /v2/core/accounts/{accountId}/persons/{id}`

### `StripeContracts1.V2.Core.ClaimableSandboxes`

- `create(_:_:)`: `POST /v2/core/claimable_sandboxes`
- `get(id:_:)`: `GET /v2/core/claimable_sandboxes/{id}`
- `renewOnboardingLink(id:_:_:)`: `POST /v2/core/claimable_sandboxes/{id}/renew_onboarding_link`

### `StripeContracts1.V2.Core.EventDestinations`

- `list(_:)`: `GET /v2/core/event_destinations`
- `create(_:_:)`: `POST /v2/core/event_destinations`
- `get(id:_:)`: `GET /v2/core/event_destinations/{id}`
- `update(id:_:_:)`: `POST /v2/core/event_destinations/{id}`
- `delete(id:_:)`: `DELETE /v2/core/event_destinations/{id}`
- `disable(id:_:)`: `POST /v2/core/event_destinations/{id}/disable`
- `enable(id:_:)`: `POST /v2/core/event_destinations/{id}/enable`
- `ping(id:_:)`: `POST /v2/core/event_destinations/{id}/ping`

### `StripeContracts1.V2.Core.Events`

- `list(_:)`: `GET /v2/core/events`
- `get(id:)`: `GET /v2/core/events/{id}`

### `StripeContracts1.V2.Core.Vault.GbBankAccounts`

- `list(_:)`: `GET /v2/core/vault/gb_bank_accounts`
- `create(_:_:)`: `POST /v2/core/vault/gb_bank_accounts`
- `get(id:)`: `GET /v2/core/vault/gb_bank_accounts/{id}`
- `archive(id:_:)`: `POST /v2/core/vault/gb_bank_accounts/{id}/archive`
- `unarchive(id:_:)`: `POST /v2/core/vault/gb_bank_accounts/{id}/unarchive`

### `StripeContracts1.V2.Core.Vault.UsBankAccounts`

- `list(_:)`: `GET /v2/core/vault/us_bank_accounts`
- `create(_:_:)`: `POST /v2/core/vault/us_bank_accounts`
- `get(id:)`: `GET /v2/core/vault/us_bank_accounts/{id}`
- `update(id:_:_:)`: `POST /v2/core/vault/us_bank_accounts/{id}`
- `archive(id:_:)`: `POST /v2/core/vault/us_bank_accounts/{id}/archive`
- `confirmMicrodeposits(id:_:_:)`: `POST /v2/core/vault/us_bank_accounts/{id}/confirm_microdeposits`
- `sendMicrodeposits(id:_:)`: `POST /v2/core/vault/us_bank_accounts/{id}/send_microdeposits`
- `unarchive(id:_:)`: `POST /v2/core/vault/us_bank_accounts/{id}/unarchive`

### `StripeContracts1.V2.MoneyManagement.Adjustments`

- `list(_:)`: `GET /v2/money_management/adjustments`
- `get(id:)`: `GET /v2/money_management/adjustments/{id}`

### `StripeContracts1.V2.MoneyManagement.FinancialAccounts`

- `list(_:)`: `GET /v2/money_management/financial_accounts`
- `get(id:_:)`: `GET /v2/money_management/financial_accounts/{id}`
- `update(id:_:_:)`: `POST /v2/money_management/financial_accounts/{id}`

### `StripeContracts1.V2.MoneyManagement.FinancialAddresses`

- `list(_:)`: `GET /v2/money_management/financial_addresses`
- `create(_:_:)`: `POST /v2/money_management/financial_addresses`
- `get(id:)`: `GET /v2/money_management/financial_addresses/{id}`

### `StripeContracts1.V2.MoneyManagement.InboundTransfers`

- `list(_:)`: `GET /v2/money_management/inbound_transfers`
- `create(_:_:)`: `POST /v2/money_management/inbound_transfers`
- `get(id:)`: `GET /v2/money_management/inbound_transfers/{id}`

### `StripeContracts1.V2.MoneyManagement.OutboundPayments`

- `list(_:)`: `GET /v2/money_management/outbound_payments`
- `create(_:_:)`: `POST /v2/money_management/outbound_payments`
- `get(id:)`: `GET /v2/money_management/outbound_payments/{id}`
- `cancel(id:_:)`: `POST /v2/money_management/outbound_payments/{id}/cancel`

### `StripeContracts1.V2.MoneyManagement.OutboundSetupIntents`

- `list(_:)`: `GET /v2/money_management/outbound_setup_intents`
- `create(_:_:)`: `POST /v2/money_management/outbound_setup_intents`
- `get(id:)`: `GET /v2/money_management/outbound_setup_intents/{id}`
- `update(id:_:_:)`: `POST /v2/money_management/outbound_setup_intents/{id}`
- `cancel(id:_:)`: `POST /v2/money_management/outbound_setup_intents/{id}/cancel`

### `StripeContracts1.V2.MoneyManagement.PayoutIntents`

- `list(_:)`: `GET /v2/money_management/payout_intents`
- `create(_:_:)`: `POST /v2/money_management/payout_intents`
- `get(id:)`: `GET /v2/money_management/payout_intents/{id}`
- `update(id:_:_:)`: `POST /v2/money_management/payout_intents/{id}`
- `cancel(id:_:)`: `POST /v2/money_management/payout_intents/{id}/cancel`
- `confirm(id:_:)`: `POST /v2/money_management/payout_intents/{id}/confirm`
- `refreshFxQuote(id:_:)`: `POST /v2/money_management/payout_intents/{id}/refresh_fx_quote`
- `refreshRecipientVerification(id:_:)`: `POST /v2/money_management/payout_intents/{id}/refresh_recipient_verification`

### `StripeContracts1.V2.MoneyManagement.PayoutMethods`

- `list(_:)`: `GET /v2/money_management/payout_methods`
- `get(id:)`: `GET /v2/money_management/payout_methods/{id}`
- `archive(id:_:)`: `POST /v2/money_management/payout_methods/{id}/archive`
- `unarchive(id:_:)`: `POST /v2/money_management/payout_methods/{id}/unarchive`

### `StripeContracts1.V2.MoneyManagement.PayoutMethodsBankAccountSpec`

- `get(_:)`: `GET /v2/money_management/payout_methods_bank_account_spec`

### `StripeContracts1.V2.MoneyManagement.ReceivedCredits`

- `list(_:)`: `GET /v2/money_management/received_credits`
- `get(id:)`: `GET /v2/money_management/received_credits/{id}`

### `StripeContracts1.V2.MoneyManagement.RecipientVerifications`

- `create(_:_:)`: `POST /v2/money_management/recipient_verifications`
- `get(id:)`: `GET /v2/money_management/recipient_verifications/{id}`
- `acknowledge(id:_:)`: `POST /v2/money_management/recipient_verifications/{id}/acknowledge`

### `StripeContracts1.V2.MoneyManagement.TestHelpers.FinancialAddresses`

- `credit(id:_:_:)`: `POST /v2/money_management/test_helpers/financial_addresses/{id}/credit`

### `StripeContracts1.V2.MoneyManagement.TransactionEntries`

- `list(_:)`: `GET /v2/money_management/transaction_entries`
- `get(id:)`: `GET /v2/money_management/transaction_entries/{id}`

### `StripeContracts1.V2.MoneyManagement.Transactions`

- `list(_:)`: `GET /v2/money_management/transactions`
- `get(id:)`: `GET /v2/money_management/transactions/{id}`
- `update(id:_:_:)`: `POST /v2/money_management/transactions/{id}`
- `refreshRegulatoryReceipt(id:_:)`: `POST /v2/money_management/transactions/{id}/refresh_regulatory_receipt`

### `StripeContracts10.WebhookEndpoints`

- `list(_:)`: `GET /v1/webhook_endpoints`
- `create(_:_:)`: `POST /v1/webhook_endpoints`
- `get(webhookEndpoint:_:)`: `GET /v1/webhook_endpoints/{webhookEndpoint}`
- `update(webhookEndpoint:_:_:)`: `POST /v1/webhook_endpoints/{webhookEndpoint}`
- `delete(webhookEndpoint:)`: `DELETE /v1/webhook_endpoints/{webhookEndpoint}`

### `StripeContracts2.Account`

- `get(_:)`: `GET /v1/account`

### `StripeContracts2.AccountLinks`

- `create(_:_:)`: `POST /v1/account_links`

### `StripeContracts2.AccountSessions`

- `create(_:_:)`: `POST /v1/account_sessions`

### `StripeContracts2.Accounts`

- `list(_:)`: `GET /v1/accounts`
- `create(_:_:)`: `POST /v1/accounts`
- `get(account:_:)`: `GET /v1/accounts/{account}`
- `update(account:_:_:)`: `POST /v1/accounts/{account}`
- `delete(account:)`: `DELETE /v1/accounts/{account}`
- `loginLinks(account:_:_:)`: `POST /v1/accounts/{account}/login_links`
- `reject(account:_:_:)`: `POST /v1/accounts/{account}/reject`
- `unreject(account:_:_:)`: `POST /v1/accounts/{account}/unreject`

### `StripeContracts2.Accounts.BankAccounts`

- `create(account:_:_:)`: `POST /v1/accounts/{account}/bank_accounts`
- `get(account:id:_:)`: `GET /v1/accounts/{account}/bank_accounts/{id}`
- `update(account:id:_:_:)`: `POST /v1/accounts/{account}/bank_accounts/{id}`
- `delete(account:id:)`: `DELETE /v1/accounts/{account}/bank_accounts/{id}`

### `StripeContracts2.Accounts.Capabilities`

- `list(account:_:)`: `GET /v1/accounts/{account}/capabilities`
- `get(account:capability:_:)`: `GET /v1/accounts/{account}/capabilities/{capability}`
- `update(account:capability:_:_:)`: `POST /v1/accounts/{account}/capabilities/{capability}`

### `StripeContracts2.Accounts.ExternalAccounts`

- `list(account:_:)`: `GET /v1/accounts/{account}/external_accounts`
- `create(account:_:_:)`: `POST /v1/accounts/{account}/external_accounts`
- `get(account:id:_:)`: `GET /v1/accounts/{account}/external_accounts/{id}`
- `update(account:id:_:_:)`: `POST /v1/accounts/{account}/external_accounts/{id}`
- `delete(account:id:)`: `DELETE /v1/accounts/{account}/external_accounts/{id}`

### `StripeContracts2.Accounts.People`

- `list(account:_:)`: `GET /v1/accounts/{account}/people`
- `create(account:_:_:)`: `POST /v1/accounts/{account}/people`
- `get(account:person:_:)`: `GET /v1/accounts/{account}/people/{person}`
- `update(account:person:_:_:)`: `POST /v1/accounts/{account}/people/{person}`
- `delete(account:person:)`: `DELETE /v1/accounts/{account}/people/{person}`

### `StripeContracts2.Accounts.Persons`

- `list(account:_:)`: `GET /v1/accounts/{account}/persons`
- `create(account:_:_:)`: `POST /v1/accounts/{account}/persons`
- `get(account:person:_:)`: `GET /v1/accounts/{account}/persons/{person}`
- `update(account:person:_:_:)`: `POST /v1/accounts/{account}/persons/{person}`
- `delete(account:person:)`: `DELETE /v1/accounts/{account}/persons/{person}`

### `StripeContracts2.ApplePay.Domains`

- `list(_:)`: `GET /v1/apple_pay/domains`
- `create(_:_:)`: `POST /v1/apple_pay/domains`
- `get(domain:_:)`: `GET /v1/apple_pay/domains/{domain}`
- `delete(domain:)`: `DELETE /v1/apple_pay/domains/{domain}`

### `StripeContracts2.ApplicationFees`

- `list(_:)`: `GET /v1/application_fees`
- `get(fee:_:)`: `GET /v1/application_fees/{fee}`
- `refund(fee:_:_:)`: `POST /v1/application_fees/{fee}/refund`

### `StripeContracts2.ApplicationFees.Refunds`

- `get(fee:id:_:)`: `GET /v1/application_fees/{fee}/refunds/{id}`
- `update(fee:id:_:_:)`: `POST /v1/application_fees/{fee}/refunds/{id}`
- `list(fee:_:)`: `GET /v1/application_fees/{fee}/refunds`
- `create(fee:_:_:)`: `POST /v1/application_fees/{fee}/refunds`

### `StripeContracts2.Apps.Installs`

- `list(_:)`: `GET /v1/apps/installs`
- `create(_:_:)`: `POST /v1/apps/installs`
- `get(id:_:)`: `GET /v1/apps/installs/{id}`
- `update(id:_:_:)`: `POST /v1/apps/installs/{id}`
- `uninstall(id:_:_:)`: `POST /v1/apps/installs/{id}/uninstall`

### `StripeContracts2.Apps.Secrets`

- `list(_:)`: `GET /v1/apps/secrets`
- `create(_:_:)`: `POST /v1/apps/secrets`

### `StripeContracts2.Apps.Secrets.Delete`

- `create(_:_:)`: `POST /v1/apps/secrets/delete`

### `StripeContracts2.Apps.Secrets.Find`

- `get(_:)`: `GET /v1/apps/secrets/find`

### `StripeContracts2.Balance`

- `get(_:)`: `GET /v1/balance`

### `StripeContracts2.Balance.History`

- `list(_:)`: `GET /v1/balance/history`
- `get(id:_:)`: `GET /v1/balance/history/{id}`

### `StripeContracts2.BalanceSettings`

- `get(_:)`: `GET /v1/balance_settings`
- `update(_:_:)`: `POST /v1/balance_settings`

### `StripeContracts2.BalanceTransactions`

- `list(_:)`: `GET /v1/balance_transactions`
- `get(id:_:)`: `GET /v1/balance_transactions/{id}`

### `StripeContracts2.Billing.Alerts`

- `list(_:)`: `GET /v1/billing/alerts`
- `create(_:_:)`: `POST /v1/billing/alerts`
- `get(id:_:)`: `GET /v1/billing/alerts/{id}`
- `activate(id:_:_:)`: `POST /v1/billing/alerts/{id}/activate`
- `archive(id:_:_:)`: `POST /v1/billing/alerts/{id}/archive`
- `deactivate(id:_:_:)`: `POST /v1/billing/alerts/{id}/deactivate`

### `StripeContracts2.Billing.CreditBalanceSummary`

- `get(_:)`: `GET /v1/billing/credit_balance_summary`

### `StripeContracts2.Billing.CreditBalanceTransactions`

- `list(_:)`: `GET /v1/billing/credit_balance_transactions`
- `get(id:_:)`: `GET /v1/billing/credit_balance_transactions/{id}`

### `StripeContracts2.Billing.CreditGrants`

- `list(_:)`: `GET /v1/billing/credit_grants`
- `create(_:_:)`: `POST /v1/billing/credit_grants`
- `get(id:_:)`: `GET /v1/billing/credit_grants/{id}`
- `update(id:_:_:)`: `POST /v1/billing/credit_grants/{id}`
- `expire(id:_:_:)`: `POST /v1/billing/credit_grants/{id}/expire`
- `void(id:_:_:)`: `POST /v1/billing/credit_grants/{id}/void`

### `StripeContracts2.Billing.FeedbackOptions`

- `list(_:)`: `GET /v1/billing/feedback_options`
- `create(_:_:)`: `POST /v1/billing/feedback_options`
- `get(id:_:)`: `GET /v1/billing/feedback_options/{id}`
- `update(id:_:_:)`: `POST /v1/billing/feedback_options/{id}`
- `deactivate(id:_:_:)`: `POST /v1/billing/feedback_options/{id}/deactivate`

### `StripeContracts2.Billing.MeterEventAdjustments`

- `create(_:_:)`: `POST /v1/billing/meter_event_adjustments`

### `StripeContracts2.Billing.MeterEvents`

- `create(_:_:)`: `POST /v1/billing/meter_events`

### `StripeContracts2.Billing.Meters`

- `list(_:)`: `GET /v1/billing/meters`
- `create(_:_:)`: `POST /v1/billing/meters`
- `get(id:_:)`: `GET /v1/billing/meters/{id}`
- `update(id:_:_:)`: `POST /v1/billing/meters/{id}`
- `deactivate(id:_:_:)`: `POST /v1/billing/meters/{id}/deactivate`
- `reactivate(id:_:_:)`: `POST /v1/billing/meters/{id}/reactivate`

### `StripeContracts2.Billing.Meters.EventSummaries`

- `list(id:_:)`: `GET /v1/billing/meters/{id}/event_summaries`

### `StripeContracts2.V2.Signals.AccountActivities`

- `create(_:_:)`: `POST /v2/signals/account_activities`
- `get(id:)`: `GET /v2/signals/account_activities/{id}`
- `delete(id:_:)`: `DELETE /v2/signals/account_activities/{id}`

### `StripeContracts2.V2.Signals.AccountEvaluations`

- `create(_:_:)`: `POST /v2/signals/account_evaluations`
- `get(id:)`: `GET /v2/signals/account_evaluations/{id}`

### `StripeContracts2.V2.Signals.AccountSignals`

- `list(_:)`: `GET /v2/signals/account_signals`
- `get(id:)`: `GET /v2/signals/account_signals/{id}`

### `StripeContracts2.V2.TestHelpers.MoneyManagement.RecipientVerifications`

- `create(_:_:)`: `POST /v2/test_helpers/money_management/recipient_verifications`

### `StripeContracts3.BillingPortal.Configurations`

- `list(_:)`: `GET /v1/billing_portal/configurations`
- `create(_:_:)`: `POST /v1/billing_portal/configurations`
- `get(configuration:_:)`: `GET /v1/billing_portal/configurations/{configuration}`
- `update(configuration:_:_:)`: `POST /v1/billing_portal/configurations/{configuration}`

### `StripeContracts3.BillingPortal.Sessions`

- `create(_:_:)`: `POST /v1/billing_portal/sessions`

### `StripeContracts3.Charges`

- `list(_:)`: `GET /v1/charges`
- `create(_:_:)`: `POST /v1/charges`
- `get(charge:_:)`: `GET /v1/charges/{charge}`
- `update(charge:_:_:)`: `POST /v1/charges/{charge}`
- `capture(charge:_:_:)`: `POST /v1/charges/{charge}/capture`
- `refund(charge:_:_:)`: `POST /v1/charges/{charge}/refund`

### `StripeContracts3.Charges.Dispute`

- `get(charge:_:)`: `GET /v1/charges/{charge}/dispute`
- `update(charge:_:_:)`: `POST /v1/charges/{charge}/dispute`

### `StripeContracts3.Charges.Dispute.Close`

- `create(charge:_:_:)`: `POST /v1/charges/{charge}/dispute/close`

### `StripeContracts3.Charges.Refunds`

- `list(charge:_:)`: `GET /v1/charges/{charge}/refunds`
- `create(charge:_:_:)`: `POST /v1/charges/{charge}/refunds`
- `get(charge:refund:_:)`: `GET /v1/charges/{charge}/refunds/{refund}`
- `update(charge:refund:_:_:)`: `POST /v1/charges/{charge}/refunds/{refund}`

### `StripeContracts3.Charges.Search`

- `list(_:)`: `GET /v1/charges/search`

### `StripeContracts3.Checkout.Sessions`

- `list(_:)`: `GET /v1/checkout/sessions`
- `create(_:_:)`: `POST /v1/checkout/sessions`
- `get(session:_:)`: `GET /v1/checkout/sessions/{session}`
- `update(session:_:_:)`: `POST /v1/checkout/sessions/{session}`
- `expire(session:_:_:)`: `POST /v1/checkout/sessions/{session}/expire`

### `StripeContracts3.Checkout.Sessions.LineItems`

- `list(session:_:)`: `GET /v1/checkout/sessions/{session}/line_items`

### `StripeContracts3.Climate.Orders`

- `list(_:)`: `GET /v1/climate/orders`
- `create(_:_:)`: `POST /v1/climate/orders`
- `get(order:_:)`: `GET /v1/climate/orders/{order}`
- `update(order:_:_:)`: `POST /v1/climate/orders/{order}`
- `cancel(order:_:_:)`: `POST /v1/climate/orders/{order}/cancel`

### `StripeContracts3.Climate.Products`

- `list(_:)`: `GET /v1/climate/products`
- `get(product:_:)`: `GET /v1/climate/products/{product}`

### `StripeContracts3.Climate.Suppliers`

- `list(_:)`: `GET /v1/climate/suppliers`
- `get(supplier:_:)`: `GET /v1/climate/suppliers/{supplier}`

### `StripeContracts3.ConfirmationTokens`

- `get(confirmationToken:_:)`: `GET /v1/confirmation_tokens/{confirmationToken}`

### `StripeContracts3.CountrySpecs`

- `list(_:)`: `GET /v1/country_specs`
- `get(country:_:)`: `GET /v1/country_specs/{country}`

### `StripeContracts3.Coupons`

- `list(_:)`: `GET /v1/coupons`
- `create(_:_:)`: `POST /v1/coupons`
- `get(coupon:_:)`: `GET /v1/coupons/{coupon}`
- `update(coupon:_:_:)`: `POST /v1/coupons/{coupon}`
- `delete(coupon:)`: `DELETE /v1/coupons/{coupon}`

### `StripeContracts3.CreditNotes`

- `list(_:)`: `GET /v1/credit_notes`
- `create(_:_:)`: `POST /v1/credit_notes`
- `get(creditNote:_:)`: `GET /v1/credit_notes/{creditNote}`
- `update(creditNote:_:_:)`: `POST /v1/credit_notes/{creditNote}`
- `void(creditNote:_:_:)`: `POST /v1/credit_notes/{creditNote}/void`

### `StripeContracts3.CreditNotes.Lines`

- `list(creditNote:_:)`: `GET /v1/credit_notes/{creditNote}/lines`

### `StripeContracts3.CreditNotes.Preview`

- `get(_:)`: `GET /v1/credit_notes/preview`

### `StripeContracts3.CreditNotes.Preview.Lines`

- `list(_:)`: `GET /v1/credit_notes/preview/lines`

### `StripeContracts3.CustomerSessions`

- `create(_:_:)`: `POST /v1/customer_sessions`

### `StripeContracts3.Customers`

- `list(_:)`: `GET /v1/customers`
- `create(_:_:)`: `POST /v1/customers`
- `get(customer:_:)`: `GET /v1/customers/{customer}`
- `update(customer:_:_:)`: `POST /v1/customers/{customer}`
- `delete(customer:)`: `DELETE /v1/customers/{customer}`
- `fundingInstructions(customer:_:_:)`: `POST /v1/customers/{customer}/funding_instructions`

### `StripeContracts3.Customers.BalanceTransactions`

- `list(customer:_:)`: `GET /v1/customers/{customer}/balance_transactions`
- `create(customer:_:_:)`: `POST /v1/customers/{customer}/balance_transactions`
- `get(customer:transaction:_:)`: `GET /v1/customers/{customer}/balance_transactions/{transaction}`
- `update(customer:transaction:_:_:)`: `POST /v1/customers/{customer}/balance_transactions/{transaction}`

### `StripeContracts3.Customers.BankAccounts`

- `list(customer:_:)`: `GET /v1/customers/{customer}/bank_accounts`
- `create(customer:_:_:)`: `POST /v1/customers/{customer}/bank_accounts`
- `get(customer:id:_:)`: `GET /v1/customers/{customer}/bank_accounts/{id}`
- `update(customer:id:_:_:)`: `POST /v1/customers/{customer}/bank_accounts/{id}`
- `delete(customer:id:_:)`: `DELETE /v1/customers/{customer}/bank_accounts/{id}`
- `verify(customer:id:_:_:)`: `POST /v1/customers/{customer}/bank_accounts/{id}/verify`

### `StripeContracts3.Customers.Cards`

- `list(customer:_:)`: `GET /v1/customers/{customer}/cards`
- `create(customer:_:_:)`: `POST /v1/customers/{customer}/cards`
- `get(customer:id:_:)`: `GET /v1/customers/{customer}/cards/{id}`
- `update(customer:id:_:_:)`: `POST /v1/customers/{customer}/cards/{id}`
- `delete(customer:id:_:)`: `DELETE /v1/customers/{customer}/cards/{id}`

### `StripeContracts3.Customers.CashBalance`

- `get(customer:_:)`: `GET /v1/customers/{customer}/cash_balance`
- `update(customer:_:_:)`: `POST /v1/customers/{customer}/cash_balance`

### `StripeContracts3.Customers.CashBalanceTransactions`

- `list(customer:_:)`: `GET /v1/customers/{customer}/cash_balance_transactions`
- `get(customer:transaction:_:)`: `GET /v1/customers/{customer}/cash_balance_transactions/{transaction}`

### `StripeContracts3.Customers.Discount`

- `get(customer:_:)`: `GET /v1/customers/{customer}/discount`
- `delete(customer:)`: `DELETE /v1/customers/{customer}/discount`

### `StripeContracts3.Customers.PaymentMethods`

- `list(customer:_:)`: `GET /v1/customers/{customer}/payment_methods`
- `get(customer:paymentMethod:_:)`: `GET /v1/customers/{customer}/payment_methods/{paymentMethod}`

### `StripeContracts3.Customers.Search`

- `list(_:)`: `GET /v1/customers/search`

### `StripeContracts3.Customers.Sources`

- `list(customer:_:)`: `GET /v1/customers/{customer}/sources`
- `create(customer:_:_:)`: `POST /v1/customers/{customer}/sources`
- `get(customer:id:_:)`: `GET /v1/customers/{customer}/sources/{id}`
- `update(customer:id:_:_:)`: `POST /v1/customers/{customer}/sources/{id}`
- `delete(customer:id:_:)`: `DELETE /v1/customers/{customer}/sources/{id}`
- `verify(customer:id:_:_:)`: `POST /v1/customers/{customer}/sources/{id}/verify`

### `StripeContracts3.Customers.Subscriptions`

- `list(customer:_:)`: `GET /v1/customers/{customer}/subscriptions`
- `create(customer:_:_:)`: `POST /v1/customers/{customer}/subscriptions`
- `get(customer:subscription:_:)`: `GET /v1/customers/{customer}/subscriptions/{subscription}`
- `update(customer:subscription:_:_:)`: `POST /v1/customers/{customer}/subscriptions/{subscription}`
- `delete(customer:subscription:_:)`: `DELETE /v1/customers/{customer}/subscriptions/{subscription}`

### `StripeContracts3.Customers.Subscriptions.Discount`

- `get(customer:subscription:_:)`: `GET /v1/customers/{customer}/subscriptions/{subscription}/discount`
- `delete(customer:subscription:)`: `DELETE /v1/customers/{customer}/subscriptions/{subscription}/discount`

### `StripeContracts3.Customers.TaxIds`

- `list(customer:_:)`: `GET /v1/customers/{customer}/tax_ids`
- `create(customer:_:_:)`: `POST /v1/customers/{customer}/tax_ids`
- `get(customer:id:_:)`: `GET /v1/customers/{customer}/tax_ids/{id}`
- `delete(customer:id:)`: `DELETE /v1/customers/{customer}/tax_ids/{id}`

### `StripeContracts4.Disputes`

- `list(_:)`: `GET /v1/disputes`
- `get(dispute:_:)`: `GET /v1/disputes/{dispute}`
- `update(dispute:_:_:)`: `POST /v1/disputes/{dispute}`
- `close(dispute:_:_:)`: `POST /v1/disputes/{dispute}/close`

### `StripeContracts4.Entitlements.ActiveEntitlements`

- `list(_:)`: `GET /v1/entitlements/active_entitlements`
- `get(id:_:)`: `GET /v1/entitlements/active_entitlements/{id}`

### `StripeContracts4.Entitlements.Features`

- `list(_:)`: `GET /v1/entitlements/features`
- `create(_:_:)`: `POST /v1/entitlements/features`
- `get(id:_:)`: `GET /v1/entitlements/features/{id}`
- `update(id:_:_:)`: `POST /v1/entitlements/features/{id}`

### `StripeContracts4.EphemeralKeys`

- `create(_:_:)`: `POST /v1/ephemeral_keys`
- `delete(key:_:)`: `DELETE /v1/ephemeral_keys/{key}`

### `StripeContracts4.Events`

- `list(_:)`: `GET /v1/events`
- `get(id:_:)`: `GET /v1/events/{id}`

### `StripeContracts4.ExchangeRates`

- `list(_:)`: `GET /v1/exchange_rates`
- `get(rateId:_:)`: `GET /v1/exchange_rates/{rateId}`

### `StripeContracts4.ExternalAccounts`

- `update(id:_:_:)`: `POST /v1/external_accounts/{id}`

### `StripeContracts4.FileLinks`

- `list(_:)`: `GET /v1/file_links`
- `create(_:_:)`: `POST /v1/file_links`
- `get(link:_:)`: `GET /v1/file_links/{link}`
- `update(link:_:_:)`: `POST /v1/file_links/{link}`

### `StripeContracts4.Files`

- `list(_:)`: `GET /v1/files`
- `create(_:_:)`: `POST https://files.stripe.com/v1/files`
- `get(file:_:)`: `GET /v1/files/{file}`

### `StripeContracts4.FinancialConnections.Accounts`

- `list(_:)`: `GET /v1/financial_connections/accounts`
- `get(account:_:)`: `GET /v1/financial_connections/accounts/{account}`
- `disconnect(account:_:_:)`: `POST /v1/financial_connections/accounts/{account}/disconnect`
- `refresh(account:_:_:)`: `POST /v1/financial_connections/accounts/{account}/refresh`
- `subscribe(account:_:_:)`: `POST /v1/financial_connections/accounts/{account}/subscribe`
- `unsubscribe(account:_:_:)`: `POST /v1/financial_connections/accounts/{account}/unsubscribe`

### `StripeContracts4.FinancialConnections.Accounts.Owners`

- `list(account:_:)`: `GET /v1/financial_connections/accounts/{account}/owners`

### `StripeContracts4.FinancialConnections.Sessions`

- `create(_:_:)`: `POST /v1/financial_connections/sessions`
- `get(session:_:)`: `GET /v1/financial_connections/sessions/{session}`

### `StripeContracts4.FinancialConnections.Transactions`

- `list(_:)`: `GET /v1/financial_connections/transactions`
- `get(transaction:_:)`: `GET /v1/financial_connections/transactions/{transaction}`

### `StripeContracts4.Forwarding.Requests`

- `list(_:)`: `GET /v1/forwarding/requests`
- `create(_:_:)`: `POST /v1/forwarding/requests`
- `get(id:_:)`: `GET /v1/forwarding/requests/{id}`

### `StripeContracts4.Identity.VerificationReports`

- `list(_:)`: `GET /v1/identity/verification_reports`
- `get(report:_:)`: `GET /v1/identity/verification_reports/{report}`

### `StripeContracts4.Identity.VerificationSessions`

- `list(_:)`: `GET /v1/identity/verification_sessions`
- `create(_:_:)`: `POST /v1/identity/verification_sessions`
- `get(session:_:)`: `GET /v1/identity/verification_sessions/{session}`
- `update(session:_:_:)`: `POST /v1/identity/verification_sessions/{session}`
- `cancel(session:_:_:)`: `POST /v1/identity/verification_sessions/{session}/cancel`
- `redact(session:_:_:)`: `POST /v1/identity/verification_sessions/{session}/redact`

### `StripeContracts4.InvoicePayments`

- `list(_:)`: `GET /v1/invoice_payments`
- `get(invoicePayment:_:)`: `GET /v1/invoice_payments/{invoicePayment}`

### `StripeContracts4.InvoiceRenderingTemplates`

- `list(_:)`: `GET /v1/invoice_rendering_templates`
- `get(template:_:)`: `GET /v1/invoice_rendering_templates/{template}`
- `archive(template:_:_:)`: `POST /v1/invoice_rendering_templates/{template}/archive`
- `unarchive(template:_:_:)`: `POST /v1/invoice_rendering_templates/{template}/unarchive`

### `StripeContracts4.Invoiceitems`

- `list(_:)`: `GET /v1/invoiceitems`
- `create(_:_:)`: `POST /v1/invoiceitems`
- `get(invoiceitem:_:)`: `GET /v1/invoiceitems/{invoiceitem}`
- `update(invoiceitem:_:_:)`: `POST /v1/invoiceitems/{invoiceitem}`
- `delete(invoiceitem:)`: `DELETE /v1/invoiceitems/{invoiceitem}`

### `StripeContracts4.Invoices`

- `list(_:)`: `GET /v1/invoices`
- `create(_:_:)`: `POST /v1/invoices`
- `get(invoice:_:)`: `GET /v1/invoices/{invoice}`
- `update(invoice:_:_:)`: `POST /v1/invoices/{invoice}`
- `delete(invoice:)`: `DELETE /v1/invoices/{invoice}`
- `addLines(invoice:_:_:)`: `POST /v1/invoices/{invoice}/add_lines`
- `attachPayment(invoice:_:_:)`: `POST /v1/invoices/{invoice}/attach_payment`
- `finalize(invoice:_:_:)`: `POST /v1/invoices/{invoice}/finalize`
- `markUncollectible(invoice:_:_:)`: `POST /v1/invoices/{invoice}/mark_uncollectible`
- `pay(invoice:_:_:)`: `POST /v1/invoices/{invoice}/pay`
- `removeLines(invoice:_:_:)`: `POST /v1/invoices/{invoice}/remove_lines`
- `send(invoice:_:_:)`: `POST /v1/invoices/{invoice}/send`
- `updateLines(invoice:_:_:)`: `POST /v1/invoices/{invoice}/update_lines`
- `void(invoice:_:_:)`: `POST /v1/invoices/{invoice}/void`

### `StripeContracts4.Invoices.CreatePreview`

- `create(_:_:)`: `POST /v1/invoices/create_preview`

### `StripeContracts4.Invoices.Lines`

- `list(invoice:_:)`: `GET /v1/invoices/{invoice}/lines`
- `update(invoice:lineItemId:_:_:)`: `POST /v1/invoices/{invoice}/lines/{lineItemId}`

### `StripeContracts4.Invoices.Search`

- `list(_:)`: `GET /v1/invoices/search`

### `StripeContracts5.Issuing.Authorizations`

- `list(_:)`: `GET /v1/issuing/authorizations`
- `get(authorization:_:)`: `GET /v1/issuing/authorizations/{authorization}`
- `update(authorization:_:_:)`: `POST /v1/issuing/authorizations/{authorization}`
- `approve(authorization:_:_:)`: `POST /v1/issuing/authorizations/{authorization}/approve`
- `decline(authorization:_:_:)`: `POST /v1/issuing/authorizations/{authorization}/decline`

### `StripeContracts5.Issuing.Cardholders`

- `list(_:)`: `GET /v1/issuing/cardholders`
- `create(_:_:)`: `POST /v1/issuing/cardholders`
- `get(cardholder:_:)`: `GET /v1/issuing/cardholders/{cardholder}`
- `update(cardholder:_:_:)`: `POST /v1/issuing/cardholders/{cardholder}`

### `StripeContracts5.Issuing.Cards`

- `list(_:)`: `GET /v1/issuing/cards`
- `create(_:_:)`: `POST /v1/issuing/cards`
- `get(card:_:)`: `GET /v1/issuing/cards/{card}`
- `update(card:_:_:)`: `POST /v1/issuing/cards/{card}`

### `StripeContracts5.Issuing.Disputes`

- `list(_:)`: `GET /v1/issuing/disputes`
- `create(_:_:)`: `POST /v1/issuing/disputes`
- `get(dispute:_:)`: `GET /v1/issuing/disputes/{dispute}`
- `update(dispute:_:_:)`: `POST /v1/issuing/disputes/{dispute}`
- `submit(dispute:_:_:)`: `POST /v1/issuing/disputes/{dispute}/submit`

### `StripeContracts5.Issuing.PersonalizationDesigns`

- `list(_:)`: `GET /v1/issuing/personalization_designs`
- `create(_:_:)`: `POST /v1/issuing/personalization_designs`
- `get(personalizationDesign:_:)`: `GET /v1/issuing/personalization_designs/{personalizationDesign}`
- `update(personalizationDesign:_:_:)`: `POST /v1/issuing/personalization_designs/{personalizationDesign}`

### `StripeContracts5.Issuing.PhysicalBundles`

- `list(_:)`: `GET /v1/issuing/physical_bundles`
- `get(physicalBundle:_:)`: `GET /v1/issuing/physical_bundles/{physicalBundle}`

### `StripeContracts5.Issuing.Settlements`

- `get(settlement:_:)`: `GET /v1/issuing/settlements/{settlement}`
- `update(settlement:_:_:)`: `POST /v1/issuing/settlements/{settlement}`

### `StripeContracts5.Issuing.Tokens`

- `list(_:)`: `GET /v1/issuing/tokens`
- `get(token:_:)`: `GET /v1/issuing/tokens/{token}`
- `update(token:_:_:)`: `POST /v1/issuing/tokens/{token}`

### `StripeContracts5.Issuing.Transactions`

- `list(_:)`: `GET /v1/issuing/transactions`
- `get(transaction:_:)`: `GET /v1/issuing/transactions/{transaction}`
- `update(transaction:_:_:)`: `POST /v1/issuing/transactions/{transaction}`

### `StripeContracts5.LinkAccountSessions`

- `create(_:_:)`: `POST /v1/link_account_sessions`
- `get(session:_:)`: `GET /v1/link_account_sessions/{session}`

### `StripeContracts5.LinkedAccounts`

- `list(_:)`: `GET /v1/linked_accounts`
- `get(account:_:)`: `GET /v1/linked_accounts/{account}`
- `disconnect(account:_:_:)`: `POST /v1/linked_accounts/{account}/disconnect`
- `refresh(account:_:_:)`: `POST /v1/linked_accounts/{account}/refresh`

### `StripeContracts5.LinkedAccounts.Owners`

- `list(account:_:)`: `GET /v1/linked_accounts/{account}/owners`

### `StripeContracts5.Mandates`

- `get(mandate:_:)`: `GET /v1/mandates/{mandate}`

### `StripeContracts5.PaymentAttemptRecords`

- `list(_:)`: `GET /v1/payment_attempt_records`
- `get(id:_:)`: `GET /v1/payment_attempt_records/{id}`

### `StripeContracts5.PaymentIntents`

- `list(_:)`: `GET /v1/payment_intents`
- `create(_:_:)`: `POST /v1/payment_intents`
- `get(intent:_:)`: `GET /v1/payment_intents/{intent}`
- `update(intent:_:_:)`: `POST /v1/payment_intents/{intent}`
- `applyCustomerBalance(intent:_:_:)`: `POST /v1/payment_intents/{intent}/apply_customer_balance`
- `cancel(intent:_:_:)`: `POST /v1/payment_intents/{intent}/cancel`
- `capture(intent:_:_:)`: `POST /v1/payment_intents/{intent}/capture`
- `confirm(intent:_:_:)`: `POST /v1/payment_intents/{intent}/confirm`
- `incrementAuthorization(intent:_:_:)`: `POST /v1/payment_intents/{intent}/increment_authorization`
- `verifyMicrodeposits(intent:_:_:)`: `POST /v1/payment_intents/{intent}/verify_microdeposits`

### `StripeContracts5.PaymentIntents.AmountDetailsLineItems`

- `list(intent:_:)`: `GET /v1/payment_intents/{intent}/amount_details_line_items`

### `StripeContracts5.PaymentIntents.Search`

- `list(_:)`: `GET /v1/payment_intents/search`

### `StripeContracts6.PaymentLinks`

- `list(_:)`: `GET /v1/payment_links`
- `create(_:_:)`: `POST /v1/payment_links`
- `get(paymentLink:_:)`: `GET /v1/payment_links/{paymentLink}`
- `update(paymentLink:_:_:)`: `POST /v1/payment_links/{paymentLink}`

### `StripeContracts6.PaymentLinks.LineItems`

- `list(paymentLink:_:)`: `GET /v1/payment_links/{paymentLink}/line_items`

### `StripeContracts6.PaymentMethodConfigurations`

- `list(_:)`: `GET /v1/payment_method_configurations`
- `create(_:_:)`: `POST /v1/payment_method_configurations`
- `get(configuration:_:)`: `GET /v1/payment_method_configurations/{configuration}`
- `update(configuration:_:_:)`: `POST /v1/payment_method_configurations/{configuration}`

### `StripeContracts6.PaymentMethodDomains`

- `list(_:)`: `GET /v1/payment_method_domains`
- `create(_:_:)`: `POST /v1/payment_method_domains`
- `get(paymentMethodDomain:_:)`: `GET /v1/payment_method_domains/{paymentMethodDomain}`
- `update(paymentMethodDomain:_:_:)`: `POST /v1/payment_method_domains/{paymentMethodDomain}`
- `validate(paymentMethodDomain:_:_:)`: `POST /v1/payment_method_domains/{paymentMethodDomain}/validate`

### `StripeContracts6.PaymentMethods`

- `list(_:)`: `GET /v1/payment_methods`
- `create(_:_:)`: `POST /v1/payment_methods`
- `get(paymentMethod:_:)`: `GET /v1/payment_methods/{paymentMethod}`
- `update(paymentMethod:_:_:)`: `POST /v1/payment_methods/{paymentMethod}`
- `attach(paymentMethod:_:_:)`: `POST /v1/payment_methods/{paymentMethod}/attach`
- `detach(paymentMethod:_:_:)`: `POST /v1/payment_methods/{paymentMethod}/detach`

### `StripeContracts6.PaymentRecords`

- `list(_:)`: `GET /v1/payment_records`
- `get(id:_:)`: `GET /v1/payment_records/{id}`
- `reportPaymentAttempt(id:_:_:)`: `POST /v1/payment_records/{id}/report_payment_attempt`
- `reportPaymentAttemptCanceled(id:_:_:)`: `POST /v1/payment_records/{id}/report_payment_attempt_canceled`
- `reportPaymentAttemptFailed(id:_:_:)`: `POST /v1/payment_records/{id}/report_payment_attempt_failed`
- `reportPaymentAttemptGuaranteed(id:_:_:)`: `POST /v1/payment_records/{id}/report_payment_attempt_guaranteed`
- `reportPaymentAttemptInformational(id:_:_:)`: `POST /v1/payment_records/{id}/report_payment_attempt_informational`
- `reportRefund(id:_:_:)`: `POST /v1/payment_records/{id}/report_refund`

### `StripeContracts6.PaymentRecords.ReportPayment`

- `create(_:_:)`: `POST /v1/payment_records/report_payment`

### `StripeContracts6.Payouts`

- `list(_:)`: `GET /v1/payouts`
- `create(_:_:)`: `POST /v1/payouts`
- `get(payout:_:)`: `GET /v1/payouts/{payout}`
- `update(payout:_:_:)`: `POST /v1/payouts/{payout}`
- `cancel(payout:_:_:)`: `POST /v1/payouts/{payout}/cancel`
- `reverse(payout:_:_:)`: `POST /v1/payouts/{payout}/reverse`

### `StripeContracts6.Plans`

- `list(_:)`: `GET /v1/plans`
- `create(_:_:)`: `POST /v1/plans`
- `get(plan:_:)`: `GET /v1/plans/{plan}`
- `update(plan:_:_:)`: `POST /v1/plans/{plan}`
- `delete(plan:)`: `DELETE /v1/plans/{plan}`

### `StripeContracts6.Prices`

- `list(_:)`: `GET /v1/prices`
- `create(_:_:)`: `POST /v1/prices`
- `get(price:_:)`: `GET /v1/prices/{price}`
- `update(price:_:_:)`: `POST /v1/prices/{price}`

### `StripeContracts6.Prices.Search`

- `list(_:)`: `GET /v1/prices/search`

### `StripeContracts6.ProductCatalog.TrialOffers`

- `list(_:)`: `GET /v1/product_catalog/trial_offers`
- `create(_:_:)`: `POST /v1/product_catalog/trial_offers`
- `get(id:_:)`: `GET /v1/product_catalog/trial_offers/{id}`
- `update(id:_:_:)`: `POST /v1/product_catalog/trial_offers/{id}`

### `StripeContracts6.Products`

- `list(_:)`: `GET /v1/products`
- `create(_:_:)`: `POST /v1/products`
- `get(product:_:)`: `GET /v1/products/{product}`
- `update(product:_:_:)`: `POST /v1/products/{product}`
- `delete(product:)`: `DELETE /v1/products/{product}`

### `StripeContracts6.Products.Features`

- `list(product:_:)`: `GET /v1/products/{product}/features`
- `create(product:_:_:)`: `POST /v1/products/{product}/features`
- `get(product:id:_:)`: `GET /v1/products/{product}/features/{id}`
- `delete(product:id:)`: `DELETE /v1/products/{product}/features/{id}`

### `StripeContracts6.Products.Search`

- `list(_:)`: `GET /v1/products/search`

### `StripeContracts6.PromotionCodes`

- `list(_:)`: `GET /v1/promotion_codes`
- `create(_:_:)`: `POST /v1/promotion_codes`
- `get(promotionCode:_:)`: `GET /v1/promotion_codes/{promotionCode}`
- `update(promotionCode:_:_:)`: `POST /v1/promotion_codes/{promotionCode}`

### `StripeContracts6.Quotes`

- `list(_:)`: `GET /v1/quotes`
- `create(_:_:)`: `POST /v1/quotes`
- `get(quote:_:)`: `GET /v1/quotes/{quote}`
- `update(quote:_:_:)`: `POST /v1/quotes/{quote}`
- `accept(quote:_:_:)`: `POST /v1/quotes/{quote}/accept`
- `cancel(quote:_:_:)`: `POST /v1/quotes/{quote}/cancel`
- `finalize(quote:_:_:)`: `POST /v1/quotes/{quote}/finalize`

### `StripeContracts6.Quotes.ComputedUpfrontLineItems`

- `list(quote:_:)`: `GET /v1/quotes/{quote}/computed_upfront_line_items`

### `StripeContracts6.Quotes.LineItems`

- `list(quote:_:)`: `GET /v1/quotes/{quote}/line_items`

### `StripeContracts6.Quotes.Pdf`

- `get(quote:_:)`: `GET https://files.stripe.com/v1/quotes/{quote}/pdf`

### `StripeContracts6.Radar.EarlyFraudWarnings`

- `list(_:)`: `GET /v1/radar/early_fraud_warnings`
- `get(earlyFraudWarning:_:)`: `GET /v1/radar/early_fraud_warnings/{earlyFraudWarning}`

### `StripeContracts6.Radar.PaymentEvaluations`

- `create(_:_:)`: `POST /v1/radar/payment_evaluations`

### `StripeContracts6.Radar.ValueListItems`

- `list(_:)`: `GET /v1/radar/value_list_items`
- `create(_:_:)`: `POST /v1/radar/value_list_items`
- `get(item:_:)`: `GET /v1/radar/value_list_items/{item}`
- `delete(item:)`: `DELETE /v1/radar/value_list_items/{item}`

### `StripeContracts6.Radar.ValueLists`

- `list(_:)`: `GET /v1/radar/value_lists`
- `create(_:_:)`: `POST /v1/radar/value_lists`
- `get(valueList:_:)`: `GET /v1/radar/value_lists/{valueList}`
- `update(valueList:_:_:)`: `POST /v1/radar/value_lists/{valueList}`
- `delete(valueList:)`: `DELETE /v1/radar/value_lists/{valueList}`

### `StripeContracts7.Refunds`

- `list(_:)`: `GET /v1/refunds`
- `create(_:_:)`: `POST /v1/refunds`
- `get(refund:_:)`: `GET /v1/refunds/{refund}`
- `update(refund:_:_:)`: `POST /v1/refunds/{refund}`
- `cancel(refund:_:_:)`: `POST /v1/refunds/{refund}/cancel`

### `StripeContracts7.Reporting.ReportRuns`

- `list(_:)`: `GET /v1/reporting/report_runs`
- `create(_:_:)`: `POST /v1/reporting/report_runs`
- `get(reportRun:_:)`: `GET /v1/reporting/report_runs/{reportRun}`

### `StripeContracts7.Reporting.ReportTypes`

- `list(_:)`: `GET /v1/reporting/report_types`
- `get(reportType:_:)`: `GET /v1/reporting/report_types/{reportType}`

### `StripeContracts7.Reviews`

- `list(_:)`: `GET /v1/reviews`
- `get(review:_:)`: `GET /v1/reviews/{review}`
- `approve(review:_:_:)`: `POST /v1/reviews/{review}/approve`

### `StripeContracts7.SetupAttempts`

- `list(_:)`: `GET /v1/setup_attempts`

### `StripeContracts7.SetupIntents`

- `list(_:)`: `GET /v1/setup_intents`
- `create(_:_:)`: `POST /v1/setup_intents`
- `get(intent:_:)`: `GET /v1/setup_intents/{intent}`
- `update(intent:_:_:)`: `POST /v1/setup_intents/{intent}`
- `cancel(intent:_:_:)`: `POST /v1/setup_intents/{intent}/cancel`
- `confirm(intent:_:_:)`: `POST /v1/setup_intents/{intent}/confirm`
- `verifyMicrodeposits(intent:_:_:)`: `POST /v1/setup_intents/{intent}/verify_microdeposits`

### `StripeContracts7.ShippingRates`

- `list(_:)`: `GET /v1/shipping_rates`
- `create(_:_:)`: `POST /v1/shipping_rates`
- `get(shippingRateToken:_:)`: `GET /v1/shipping_rates/{shippingRateToken}`
- `update(shippingRateToken:_:_:)`: `POST /v1/shipping_rates/{shippingRateToken}`

### `StripeContracts7.Sigma.SavedQueries`

- `update(id:_:_:)`: `POST /v1/sigma/saved_queries/{id}`

### `StripeContracts7.Sigma.ScheduledQueryRuns`

- `list(_:)`: `GET /v1/sigma/scheduled_query_runs`
- `get(scheduledQueryRun:_:)`: `GET /v1/sigma/scheduled_query_runs/{scheduledQueryRun}`

### `StripeContracts7.Sources`

- `create(_:_:)`: `POST /v1/sources`
- `get(source:_:)`: `GET /v1/sources/{source}`
- `update(source:_:_:)`: `POST /v1/sources/{source}`
- `verify(source:_:_:)`: `POST /v1/sources/{source}/verify`

### `StripeContracts7.Sources.MandateNotifications`

- `get(source:mandateNotification:_:)`: `GET /v1/sources/{source}/mandate_notifications/{mandateNotification}`

### `StripeContracts7.Sources.SourceTransactions`

- `list(source:_:)`: `GET /v1/sources/{source}/source_transactions`
- `get(source:sourceTransaction:_:)`: `GET /v1/sources/{source}/source_transactions/{sourceTransaction}`

### `StripeContracts7.SubscriptionItems`

- `list(_:)`: `GET /v1/subscription_items`
- `create(_:_:)`: `POST /v1/subscription_items`
- `get(item:_:)`: `GET /v1/subscription_items/{item}`
- `update(item:_:_:)`: `POST /v1/subscription_items/{item}`
- `delete(item:_:)`: `DELETE /v1/subscription_items/{item}`

### `StripeContracts7.SubscriptionSchedules`

- `list(_:)`: `GET /v1/subscription_schedules`
- `create(_:_:)`: `POST /v1/subscription_schedules`
- `get(schedule:_:)`: `GET /v1/subscription_schedules/{schedule}`
- `update(schedule:_:_:)`: `POST /v1/subscription_schedules/{schedule}`
- `cancel(schedule:_:_:)`: `POST /v1/subscription_schedules/{schedule}/cancel`
- `release(schedule:_:_:)`: `POST /v1/subscription_schedules/{schedule}/release`

### `StripeContracts7.Subscriptions`

- `list(_:)`: `GET /v1/subscriptions`
- `create(_:_:)`: `POST /v1/subscriptions`
- `migrate(subscription:_:_:)`: `POST /v1/subscriptions/{subscription}/migrate`
- `pause(subscription:_:_:)`: `POST /v1/subscriptions/{subscription}/pause`
- `resume(subscription:_:_:)`: `POST /v1/subscriptions/{subscription}/resume`
- `get(subscription:_:)`: `GET /v1/subscriptions/{subscription}`
- `update(subscription:_:_:)`: `POST /v1/subscriptions/{subscription}`
- `delete(subscription:_:)`: `DELETE /v1/subscriptions/{subscription}`

### `StripeContracts7.Subscriptions.Discount`

- `delete(subscription:)`: `DELETE /v1/subscriptions/{subscription}/discount`

### `StripeContracts7.Subscriptions.Search`

- `list(_:)`: `GET /v1/subscriptions/search`

### `StripeContracts8.Tax.Associations.Find`

- `get(_:)`: `GET /v1/tax/associations/find`

### `StripeContracts8.Tax.Calculations`

- `create(_:_:)`: `POST /v1/tax/calculations`
- `get(calculation:_:)`: `GET /v1/tax/calculations/{calculation}`

### `StripeContracts8.Tax.Calculations.LineItems`

- `list(calculation:_:)`: `GET /v1/tax/calculations/{calculation}/line_items`

### `StripeContracts8.Tax.Locations`

- `list(_:)`: `GET /v1/tax/locations`
- `create(_:_:)`: `POST /v1/tax/locations`
- `get(location:_:)`: `GET /v1/tax/locations/{location}`

### `StripeContracts8.Tax.Registrations`

- `list(_:)`: `GET /v1/tax/registrations`
- `create(_:_:)`: `POST /v1/tax/registrations`
- `get(id:_:)`: `GET /v1/tax/registrations/{id}`
- `update(id:_:_:)`: `POST /v1/tax/registrations/{id}`

### `StripeContracts8.Tax.Settings`

- `get(_:)`: `GET /v1/tax/settings`
- `update(_:_:)`: `POST /v1/tax/settings`

### `StripeContracts8.Tax.Transactions`

- `get(transaction:_:)`: `GET /v1/tax/transactions/{transaction}`

### `StripeContracts8.Tax.Transactions.CreateFromCalculation`

- `create(_:_:)`: `POST /v1/tax/transactions/create_from_calculation`

### `StripeContracts8.Tax.Transactions.CreateReversal`

- `create(_:_:)`: `POST /v1/tax/transactions/create_reversal`

### `StripeContracts8.Tax.Transactions.LineItems`

- `list(transaction:_:)`: `GET /v1/tax/transactions/{transaction}/line_items`

### `StripeContracts8.TaxCodes`

- `list(_:)`: `GET /v1/tax_codes`
- `get(id:_:)`: `GET /v1/tax_codes/{id}`

### `StripeContracts8.TaxIds`

- `list(_:)`: `GET /v1/tax_ids`
- `create(_:_:)`: `POST /v1/tax_ids`
- `get(id:_:)`: `GET /v1/tax_ids/{id}`
- `delete(id:)`: `DELETE /v1/tax_ids/{id}`

### `StripeContracts8.TaxRates`

- `list(_:)`: `GET /v1/tax_rates`
- `create(_:_:)`: `POST /v1/tax_rates`
- `get(taxRate:_:)`: `GET /v1/tax_rates/{taxRate}`
- `update(taxRate:_:_:)`: `POST /v1/tax_rates/{taxRate}`

### `StripeContracts8.Terminal.Configurations`

- `list(_:)`: `GET /v1/terminal/configurations`
- `create(_:_:)`: `POST /v1/terminal/configurations`
- `get(configuration:_:)`: `GET /v1/terminal/configurations/{configuration}`
- `update(configuration:_:_:)`: `POST /v1/terminal/configurations/{configuration}`
- `delete(configuration:)`: `DELETE /v1/terminal/configurations/{configuration}`

### `StripeContracts8.Terminal.ConnectionTokens`

- `create(_:_:)`: `POST /v1/terminal/connection_tokens`

### `StripeContracts8.Terminal.DeployPlans`

- `list(_:)`: `GET /v1/terminal/deploy_plans`
- `create(_:_:)`: `POST /v1/terminal/deploy_plans`
- `get(deployPlan:_:)`: `GET /v1/terminal/deploy_plans/{deployPlan}`
- `activate(deployPlan:_:_:)`: `POST /v1/terminal/deploy_plans/{deployPlan}/activate`
- `advance(deployPlan:_:_:)`: `POST /v1/terminal/deploy_plans/{deployPlan}/advance`
- `pause(deployPlan:_:_:)`: `POST /v1/terminal/deploy_plans/{deployPlan}/pause`

### `StripeContracts8.Terminal.DeviceAssetVersions`

- `list(_:)`: `GET /v1/terminal/device_asset_versions`
- `create(_:_:)`: `POST /v1/terminal/device_asset_versions`
- `get(deviceAssetVersion:_:)`: `GET /v1/terminal/device_asset_versions/{deviceAssetVersion}`
- `update(deviceAssetVersion:_:_:)`: `POST /v1/terminal/device_asset_versions/{deviceAssetVersion}`
- `archive(deviceAssetVersion:_:_:)`: `POST /v1/terminal/device_asset_versions/{deviceAssetVersion}/archive`
- `unarchive(deviceAssetVersion:_:_:)`: `POST /v1/terminal/device_asset_versions/{deviceAssetVersion}/unarchive`

### `StripeContracts8.Terminal.DeviceAssets`

- `list(_:)`: `GET /v1/terminal/device_assets`
- `create(_:_:)`: `POST /v1/terminal/device_assets`
- `get(deviceAsset:_:)`: `GET /v1/terminal/device_assets/{deviceAsset}`
- `archive(deviceAsset:_:_:)`: `POST /v1/terminal/device_assets/{deviceAsset}/archive`
- `unarchive(deviceAsset:_:_:)`: `POST /v1/terminal/device_assets/{deviceAsset}/unarchive`

### `StripeContracts8.Terminal.DeviceDeployGroups`

- `list(_:)`: `GET /v1/terminal/device_deploy_groups`
- `create(_:_:)`: `POST /v1/terminal/device_deploy_groups`
- `get(deviceDeployGroup:_:)`: `GET /v1/terminal/device_deploy_groups/{deviceDeployGroup}`
- `update(deviceDeployGroup:_:_:)`: `POST /v1/terminal/device_deploy_groups/{deviceDeployGroup}`
- `delete(deviceDeployGroup:)`: `DELETE /v1/terminal/device_deploy_groups/{deviceDeployGroup}`

### `StripeContracts8.Terminal.Locations`

- `list(_:)`: `GET /v1/terminal/locations`
- `create(_:_:)`: `POST /v1/terminal/locations`
- `get(location:_:)`: `GET /v1/terminal/locations/{location}`
- `update(location:_:_:)`: `POST /v1/terminal/locations/{location}`
- `delete(location:)`: `DELETE /v1/terminal/locations/{location}`

### `StripeContracts8.Terminal.OnboardingLinks`

- `create(_:_:)`: `POST /v1/terminal/onboarding_links`

### `StripeContracts8.Terminal.Readers`

- `list(_:)`: `GET /v1/terminal/readers`
- `create(_:_:)`: `POST /v1/terminal/readers`
- `get(reader:_:)`: `GET /v1/terminal/readers/{reader}`
- `update(reader:_:_:)`: `POST /v1/terminal/readers/{reader}`
- `delete(reader:)`: `DELETE /v1/terminal/readers/{reader}`
- `cancelAction(reader:_:_:)`: `POST /v1/terminal/readers/{reader}/cancel_action`
- `collectInputs(reader:_:_:)`: `POST /v1/terminal/readers/{reader}/collect_inputs`
- `collectPaymentMethod(reader:_:_:)`: `POST /v1/terminal/readers/{reader}/collect_payment_method`
- `confirmPaymentIntent(reader:_:_:)`: `POST /v1/terminal/readers/{reader}/confirm_payment_intent`
- `processPaymentIntent(reader:_:_:)`: `POST /v1/terminal/readers/{reader}/process_payment_intent`
- `processSetupIntent(reader:_:_:)`: `POST /v1/terminal/readers/{reader}/process_setup_intent`
- `refundPayment(reader:_:_:)`: `POST /v1/terminal/readers/{reader}/refund_payment`
- `setReaderDisplay(reader:_:_:)`: `POST /v1/terminal/readers/{reader}/set_reader_display`

### `StripeContracts8.Terminal.Refunds`

- `create(_:_:)`: `POST /v1/terminal/refunds`

### `StripeContracts9.TestHelpers.ConfirmationTokens`

- `create(_:_:)`: `POST /v1/test_helpers/confirmation_tokens`

### `StripeContracts9.TestHelpers.Customers`

- `fundCashBalance(customer:_:_:)`: `POST /v1/test_helpers/customers/{customer}/fund_cash_balance`

### `StripeContracts9.TestHelpers.Issuing.Authorizations`

- `create(_:_:)`: `POST /v1/test_helpers/issuing/authorizations`
- `capture(authorization:_:_:)`: `POST /v1/test_helpers/issuing/authorizations/{authorization}/capture`
- `expire(authorization:_:_:)`: `POST /v1/test_helpers/issuing/authorizations/{authorization}/expire`
- `finalizeAmount(authorization:_:_:)`: `POST /v1/test_helpers/issuing/authorizations/{authorization}/finalize_amount`
- `increment(authorization:_:_:)`: `POST /v1/test_helpers/issuing/authorizations/{authorization}/increment`
- `reverse(authorization:_:_:)`: `POST /v1/test_helpers/issuing/authorizations/{authorization}/reverse`

### `StripeContracts9.TestHelpers.Issuing.Authorizations.FraudChallenges.Respond`

- `create(authorization:_:_:)`: `POST /v1/test_helpers/issuing/authorizations/{authorization}/fraud_challenges/respond`

### `StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Deliver`

- `create(card:_:_:)`: `POST /v1/test_helpers/issuing/cards/{card}/shipping/deliver`

### `StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Fail`

- `create(card:_:_:)`: `POST /v1/test_helpers/issuing/cards/{card}/shipping/fail`

### `StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Return`

- `create(card:_:_:)`: `POST /v1/test_helpers/issuing/cards/{card}/shipping/return`

### `StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Ship`

- `create(card:_:_:)`: `POST /v1/test_helpers/issuing/cards/{card}/shipping/ship`

### `StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Submit`

- `create(card:_:_:)`: `POST /v1/test_helpers/issuing/cards/{card}/shipping/submit`

### `StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns`

- `activate(personalizationDesign:_:_:)`: `POST /v1/test_helpers/issuing/personalization_designs/{personalizationDesign}/activate`
- `deactivate(personalizationDesign:_:_:)`: `POST /v1/test_helpers/issuing/personalization_designs/{personalizationDesign}/deactivate`
- `reject(personalizationDesign:_:_:)`: `POST /v1/test_helpers/issuing/personalization_designs/{personalizationDesign}/reject`

### `StripeContracts9.TestHelpers.Issuing.Settlements`

- `create(_:_:)`: `POST /v1/test_helpers/issuing/settlements`
- `complete(settlement:_:_:)`: `POST /v1/test_helpers/issuing/settlements/{settlement}/complete`

### `StripeContracts9.TestHelpers.Issuing.Transactions`

- `refund(transaction:_:_:)`: `POST /v1/test_helpers/issuing/transactions/{transaction}/refund`

### `StripeContracts9.TestHelpers.Issuing.Transactions.CreateForceCapture`

- `create(_:_:)`: `POST /v1/test_helpers/issuing/transactions/create_force_capture`

### `StripeContracts9.TestHelpers.Issuing.Transactions.CreateUnlinkedRefund`

- `create(_:_:)`: `POST /v1/test_helpers/issuing/transactions/create_unlinked_refund`

### `StripeContracts9.TestHelpers.Refunds`

- `expire(refund:_:_:)`: `POST /v1/test_helpers/refunds/{refund}/expire`

### `StripeContracts9.TestHelpers.Terminal.Readers`

- `presentPaymentMethod(reader:_:_:)`: `POST /v1/test_helpers/terminal/readers/{reader}/present_payment_method`
- `succeedInputCollection(reader:_:_:)`: `POST /v1/test_helpers/terminal/readers/{reader}/succeed_input_collection`
- `timeoutInputCollection(reader:_:_:)`: `POST /v1/test_helpers/terminal/readers/{reader}/timeout_input_collection`

### `StripeContracts9.TestHelpers.TestClocks`

- `list(_:)`: `GET /v1/test_helpers/test_clocks`
- `create(_:_:)`: `POST /v1/test_helpers/test_clocks`
- `get(testClock:_:)`: `GET /v1/test_helpers/test_clocks/{testClock}`
- `delete(testClock:)`: `DELETE /v1/test_helpers/test_clocks/{testClock}`
- `advance(testClock:_:_:)`: `POST /v1/test_helpers/test_clocks/{testClock}/advance`

### `StripeContracts9.TestHelpers.Treasury.InboundTransfers`

- `fail(id:_:_:)`: `POST /v1/test_helpers/treasury/inbound_transfers/{id}/fail`
- `return(id:_:_:)`: `POST /v1/test_helpers/treasury/inbound_transfers/{id}/return`
- `succeed(id:_:_:)`: `POST /v1/test_helpers/treasury/inbound_transfers/{id}/succeed`

### `StripeContracts9.TestHelpers.Treasury.OutboundPayments`

- `update(id:_:_:)`: `POST /v1/test_helpers/treasury/outbound_payments/{id}`
- `fail(id:_:_:)`: `POST /v1/test_helpers/treasury/outbound_payments/{id}/fail`
- `post(id:_:_:)`: `POST /v1/test_helpers/treasury/outbound_payments/{id}/post`
- `return(id:_:_:)`: `POST /v1/test_helpers/treasury/outbound_payments/{id}/return`

### `StripeContracts9.TestHelpers.Treasury.OutboundTransfers`

- `update(outboundTransfer:_:_:)`: `POST /v1/test_helpers/treasury/outbound_transfers/{outboundTransfer}`
- `fail(outboundTransfer:_:_:)`: `POST /v1/test_helpers/treasury/outbound_transfers/{outboundTransfer}/fail`
- `post(outboundTransfer:_:_:)`: `POST /v1/test_helpers/treasury/outbound_transfers/{outboundTransfer}/post`
- `return(outboundTransfer:_:_:)`: `POST /v1/test_helpers/treasury/outbound_transfers/{outboundTransfer}/return`

### `StripeContracts9.TestHelpers.Treasury.ReceivedCredits`

- `create(_:_:)`: `POST /v1/test_helpers/treasury/received_credits`

### `StripeContracts9.TestHelpers.Treasury.ReceivedDebits`

- `create(_:_:)`: `POST /v1/test_helpers/treasury/received_debits`

### `StripeContracts9.ThreeDSecure.Authentications`

- `list(_:)`: `GET /v1/three_d_secure/authentications`
- `create(_:_:)`: `POST /v1/three_d_secure/authentications`
- `get(authentication:_:)`: `GET /v1/three_d_secure/authentications/{authentication}`
- `cancel(authentication:_:_:)`: `POST /v1/three_d_secure/authentications/{authentication}/cancel`
- `submit(authentication:_:_:)`: `POST /v1/three_d_secure/authentications/{authentication}/submit`

### `StripeContracts9.Tokens`

- `create(_:_:)`: `POST /v1/tokens`
- `get(token:_:)`: `GET /v1/tokens/{token}`

### `StripeContracts9.Topups`

- `list(_:)`: `GET /v1/topups`
- `create(_:_:)`: `POST /v1/topups`
- `get(topup:_:)`: `GET /v1/topups/{topup}`
- `update(topup:_:_:)`: `POST /v1/topups/{topup}`
- `cancel(topup:_:_:)`: `POST /v1/topups/{topup}/cancel`

### `StripeContracts9.Transfers`

- `list(_:)`: `GET /v1/transfers`
- `create(_:_:)`: `POST /v1/transfers`
- `get(transfer:_:)`: `GET /v1/transfers/{transfer}`
- `update(transfer:_:_:)`: `POST /v1/transfers/{transfer}`

### `StripeContracts9.Transfers.Reversals`

- `get(transfer:id:_:)`: `GET /v1/transfers/{transfer}/reversals/{id}`
- `update(transfer:id:_:_:)`: `POST /v1/transfers/{transfer}/reversals/{id}`
- `list(transfer:_:)`: `GET /v1/transfers/{transfer}/reversals`
- `create(transfer:_:_:)`: `POST /v1/transfers/{transfer}/reversals`

### `StripeContracts9.Treasury.CreditReversals`

- `list(_:)`: `GET /v1/treasury/credit_reversals`
- `create(_:_:)`: `POST /v1/treasury/credit_reversals`
- `get(creditReversal:_:)`: `GET /v1/treasury/credit_reversals/{creditReversal}`

### `StripeContracts9.Treasury.DebitReversals`

- `list(_:)`: `GET /v1/treasury/debit_reversals`
- `create(_:_:)`: `POST /v1/treasury/debit_reversals`
- `get(debitReversal:_:)`: `GET /v1/treasury/debit_reversals/{debitReversal}`

### `StripeContracts9.Treasury.FinancialAccounts`

- `list(_:)`: `GET /v1/treasury/financial_accounts`
- `create(_:_:)`: `POST /v1/treasury/financial_accounts`
- `get(financialAccount:_:)`: `GET /v1/treasury/financial_accounts/{financialAccount}`
- `update(financialAccount:_:_:)`: `POST /v1/treasury/financial_accounts/{financialAccount}`
- `close(financialAccount:_:_:)`: `POST /v1/treasury/financial_accounts/{financialAccount}/close`

### `StripeContracts9.Treasury.FinancialAccounts.Features`

- `get(financialAccount:_:)`: `GET /v1/treasury/financial_accounts/{financialAccount}/features`
- `update(financialAccount:_:_:)`: `POST /v1/treasury/financial_accounts/{financialAccount}/features`

### `StripeContracts9.Treasury.InboundTransfers`

- `list(_:)`: `GET /v1/treasury/inbound_transfers`
- `create(_:_:)`: `POST /v1/treasury/inbound_transfers`
- `cancel(inboundTransfer:_:_:)`: `POST /v1/treasury/inbound_transfers/{inboundTransfer}/cancel`
- `get(inboundTransfer:_:)`: `GET /v1/treasury/inbound_transfers/{inboundTransfer}`

### `StripeContracts9.Treasury.OutboundPayments`

- `list(_:)`: `GET /v1/treasury/outbound_payments`
- `create(_:_:)`: `POST /v1/treasury/outbound_payments`
- `get(id:_:)`: `GET /v1/treasury/outbound_payments/{id}`
- `cancel(id:_:_:)`: `POST /v1/treasury/outbound_payments/{id}/cancel`

### `StripeContracts9.Treasury.OutboundTransfers`

- `list(_:)`: `GET /v1/treasury/outbound_transfers`
- `create(_:_:)`: `POST /v1/treasury/outbound_transfers`
- `get(outboundTransfer:_:)`: `GET /v1/treasury/outbound_transfers/{outboundTransfer}`
- `cancel(outboundTransfer:_:_:)`: `POST /v1/treasury/outbound_transfers/{outboundTransfer}/cancel`

### `StripeContracts9.Treasury.ReceivedCredits`

- `list(_:)`: `GET /v1/treasury/received_credits`
- `get(id:_:)`: `GET /v1/treasury/received_credits/{id}`

### `StripeContracts9.Treasury.ReceivedDebits`

- `list(_:)`: `GET /v1/treasury/received_debits`
- `get(id:_:)`: `GET /v1/treasury/received_debits/{id}`

### `StripeContracts9.Treasury.TransactionEntries`

- `list(_:)`: `GET /v1/treasury/transaction_entries`
- `get(id:_:)`: `GET /v1/treasury/transaction_entries/{id}`

### `StripeContracts9.Treasury.Transactions`

- `list(_:)`: `GET /v1/treasury/transactions`
- `get(id:_:)`: `GET /v1/treasury/transactions/{id}`

## Laws

- `Stripe.API.Laws.answers(_:_:at:as:)`
- `Stripe.API.Laws.reads(_:)`
- `Stripe.API.Laws.recorded(_:_:at:as:)`
