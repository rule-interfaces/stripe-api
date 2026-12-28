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

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Stripe

- `Stripe` (enum)
- `Stripe.API` (struct)
- `Stripe.API.Interface` (protocol)
- `Stripe.Account` (struct)
- `Stripe.Account.Create` (struct)
- `Stripe.Account.Create.Capabilities` (struct)
- `Stripe.Account.Create.Capability` (struct)
- `Stripe.Account.Kind` (enum)
- `Stripe.Account.Link` (struct)
- `Stripe.Account.Link.Create` (struct)
- `Stripe.Account.Link.Kind` (enum)
- `Stripe.Account.Links` (struct)
- `Stripe.Account.Links.Interface` (protocol)
- `Stripe.Accounts` (struct)
- `Stripe.Accounts.Interface` (protocol)
- `Stripe.Balance` (enum)
- `Stripe.Balance.API` (struct)
- `Stripe.Balance.API.Interface` (protocol)
- `Stripe.Balance.Transaction` (struct)
- `Stripe.Balance.Transaction.Expansion` (enum)
- `Stripe.Balance.Transaction.Kind` (struct)
- `Stripe.Balance.Transaction.Page` (struct)
- `Stripe.Balance.Transaction.Source` (enum)
- `Stripe.Balance.Transaction.Source.Coder` (struct)
- `Stripe.Balance.Transaction.Source.Coder.Buffer` (typealias)
- `Stripe.Balance.Transaction.Source.Coder.Failure` (typealias)
- `Stripe.Balance.Transaction.Source.Coder.Input` (typealias)
- `Stripe.Balance.Transaction.Source.Coder.Output` (typealias)
- `Stripe.Balance.Transactions` (struct)
- `Stripe.Balance.Transactions.Interface` (protocol)
- `Stripe.Billing` (enum)
- `Stripe.Billing.API` (struct)
- `Stripe.Billing.API.Interface` (protocol)
- `Stripe.Billing.Meter` (enum)
- `Stripe.Billing.Meter.API` (struct)
- `Stripe.Billing.Meter.API.Interface` (protocol)
- `Stripe.Billing.Meter.Event` (struct)
- `Stripe.Billing.Meter.Event.Create` (struct)
- `Stripe.Billing.Meter.Events` (struct)
- `Stripe.Billing.Meter.Events.Interface` (protocol)
- `Stripe.Billing.Portal` (enum)
- `Stripe.Billing.Portal.API` (struct)
- `Stripe.Billing.Portal.API.Interface` (protocol)
- `Stripe.Billing.Portal.Session` (struct)
- `Stripe.Billing.Portal.Session.Create` (struct)
- `Stripe.Billing.Portal.Sessions` (struct)
- `Stripe.Billing.Portal.Sessions.Interface` (protocol)
- `Stripe.Charge` (struct)
- `Stripe.Checkout` (enum)
- `Stripe.Checkout.API` (struct)
- `Stripe.Checkout.API.Interface` (protocol)
- `Stripe.Checkout.Session` (struct)
- `Stripe.Checkout.Session.Create` (struct)
- `Stripe.Checkout.Session.Create.Collection` (enum)
- `Stripe.Checkout.Session.Create.Creation` (enum)
- `Stripe.Checkout.Session.Create.Destination` (struct)
- `Stripe.Checkout.Session.Create.Field` (struct)
- `Stripe.Checkout.Session.Create.Field.Kind` (enum)
- `Stripe.Checkout.Session.Create.Field.Label` (struct)
- `Stripe.Checkout.Session.Create.Field.Label.Kind` (enum)
- `Stripe.Checkout.Session.Create.Field.Text` (struct)
- `Stripe.Checkout.Session.Create.Item` (struct)
- `Stripe.Checkout.Session.Create.Item.Price` (struct)
- `Stripe.Checkout.Session.Create.Item.Price.Product` (struct)
- `Stripe.Checkout.Session.Create.Item.Price.Recurring` (struct)
- `Stripe.Checkout.Session.Create.Item.Price.Recurring.Interval` (enum)
- `Stripe.Checkout.Session.Create.Subscription` (struct)
- `Stripe.Checkout.Session.Create.Toggle` (struct)
- `Stripe.Checkout.Session.Details` (struct)
- `Stripe.Checkout.Session.Expansion` (enum)
- `Stripe.Checkout.Session.Field` (struct)
- `Stripe.Checkout.Session.Field.Text` (struct)
- `Stripe.Checkout.Session.ID` (struct)
- `Stripe.Checkout.Session.Mode` (enum)
- `Stripe.Checkout.Session.Page` (struct)
- `Stripe.Checkout.Session.Paid` (enum)
- `Stripe.Checkout.Session.Status` (enum)
- `Stripe.Checkout.Session.Totals` (struct)
- `Stripe.Checkout.Session.Update` (struct)
- `Stripe.Checkout.Sessions` (struct)
- `Stripe.Checkout.Sessions.Interface` (protocol)
- `Stripe.Connect` (enum)
- `Stripe.Connect.API` (struct)
- `Stripe.Connect.API.Interface` (protocol)
- `Stripe.Contact` (struct)
- `Stripe.Coupon` (struct)
- `Stripe.Coupon.Duration` (enum)
- `Stripe.Coupons` (struct)
- `Stripe.Coupons.Interface` (protocol)
- `Stripe.Currency` (struct)
- `Stripe.Customer` (struct)
- `Stripe.Customer.Create` (struct)
- `Stripe.Customer.Invoice` (enum)
- `Stripe.Customer.Invoice.Defaults` (struct)
- `Stripe.Customer.Invoice.Field` (struct)
- `Stripe.Customer.Invoice.Settings` (struct)
- `Stripe.Customer.Update` (struct)
- `Stripe.Customers` (struct)
- `Stripe.Customers.Interface` (protocol)
- `Stripe.Discount` (struct)
- `Stripe.Discount.Grant` (struct)
- `Stripe.Dispute` (struct)
- `Stripe.Dispute.Page` (typealias)
- `Stripe.Disputes` (struct)
- `Stripe.Disputes.Interface` (protocol)
- `Stripe.Each` (struct)
- `Stripe.Error` (struct)
- `Stripe.Error.Envelope` (struct)
- `Stripe.Event` (struct)
- `Stripe.Event.Data` (struct)
- `Stripe.Event.Kind` (enum)
- `Stripe.Event.Object` (struct)
- `Stripe.Event.Object.Coder` (struct)
- `Stripe.Event.Object.Coder.Buffer` (typealias)
- `Stripe.Event.Object.Coder.Failure` (typealias)
- `Stripe.Event.Object.Coder.Input` (typealias)
- `Stripe.Event.Object.Coder.Output` (typealias)
- `Stripe.Expandable` (enum)
- `Stripe.Expandable.Coder` (struct)
- `Stripe.Expandable.Coder.Buffer` (typealias)
- `Stripe.Expandable.Coder.Failure` (typealias)
- `Stripe.Expandable.Coder.Input` (typealias)
- `Stripe.Expandable.Coder.Output` (typealias)
- `Stripe.Failure` (enum)
- `Stripe.Failure.Refusal` (struct)
- `Stripe.Failure.Refusal.Body` (typealias)
- `Stripe.Failure.Refusal.Buffer` (typealias)
- `Stripe.Failure.Refusal.Failure` (typealias)
- `Stripe.Failure.Refusal.Input` (typealias)
- `Stripe.Failure.Refusal.Output` (typealias)
- `Stripe.Idempotency` (enum)
- `Stripe.Idempotency.Key` (struct)
- `Stripe.Identifier` (struct)
- `Stripe.Invoice` (struct)
- `Stripe.Invoice.Confirmation` (struct)
- `Stripe.Invoice.Details` (struct)
- `Stripe.Invoice.Expansion` (enum)
- `Stripe.Invoice.Line` (struct)
- `Stripe.Invoice.Line.Parent` (struct)
- `Stripe.Invoice.Line.Parent.Details` (struct)
- `Stripe.Invoice.Line.Period` (struct)
- `Stripe.Invoice.Line.Pricing` (struct)
- `Stripe.Invoice.Line.Pricing.Details` (struct)
- `Stripe.Invoice.Lines` (struct)
- `Stripe.Invoice.Page` (struct)
- `Stripe.Invoice.Parent` (struct)
- `Stripe.Invoice.Pay` (struct)
- `Stripe.Invoice.Payment` (struct)
- `Stripe.Invoice.Payment.Source` (struct)
- `Stripe.Invoice.Payments` (struct)
- `Stripe.Invoice.Preview` (struct)
- `Stripe.Invoice.Preview.Change` (struct)
- `Stripe.Invoice.Status` (enum)
- `Stripe.Invoices` (struct)
- `Stripe.Invoices.Interface` (protocol)
- `Stripe.List` (struct)
- `Stripe.Listed` (protocol)
- `Stripe.Mode` (enum)
- `Stripe.Mode.Codec` (typealias)
- `Stripe.Mode.Flag` (struct)
- `Stripe.Mode.Flag.Buffer` (typealias)
- `Stripe.Mode.Flag.Failure` (typealias)
- `Stripe.Mode.Flag.Input` (typealias)
- `Stripe.Mode.Flag.Output` (typealias)
- `Stripe.Page` (struct)
- `Stripe.Paging` (protocol)
- `Stripe.Payment` (enum)
- `Stripe.Payment.API` (struct)
- `Stripe.Payment.API.Interface` (protocol)
- `Stripe.Payment.Intent` (struct)
- `Stripe.Payment.Intent.Confirm` (struct)
- `Stripe.Payment.Intent.Create` (struct)
- `Stripe.Payment.Intent.Expansion` (enum)
- `Stripe.Payment.Intent.Status` (enum)
- `Stripe.Payment.Intents` (struct)
- `Stripe.Payment.Intents.Interface` (protocol)
- `Stripe.Payment.Link` (struct)
- `Stripe.Payment.Method` (struct)
- `Stripe.Payment.Method.Attach` (struct)
- `Stripe.Payment.Method.Card` (struct)
- `Stripe.Payment.Method.Card.Brand` (enum)
- `Stripe.Payment.Method.Kind` (enum)
- `Stripe.Payment.Method.Page` (struct)
- `Stripe.Payment.Methods` (struct)
- `Stripe.Payment.Methods.Interface` (protocol)
- `Stripe.Payout` (struct)
- `Stripe.Payout.Arrival` (struct)
- `Stripe.Payout.Page` (struct)
- `Stripe.Payout.Status` (struct)
- `Stripe.Payouts` (struct)
- `Stripe.Payouts.Interface` (protocol)
- `Stripe.Price` (struct)
- `Stripe.Price.Page` (struct)
- `Stripe.Price.Recurring` (struct)
- `Stripe.Price.Recurring.Interval` (enum)
- `Stripe.Prices` (struct)
- `Stripe.Prices.Interface` (protocol)
- `Stripe.Product` (struct)
- `Stripe.Refund` (struct)
- `Stripe.Refund.Expansion` (enum)
- `Stripe.Refund.Page` (struct)
- `Stripe.Refund.Status` (enum)
- `Stripe.Refunds` (struct)
- `Stripe.Refunds.Interface` (protocol)
- `Stripe.Subscription` (struct)
- `Stripe.Subscription.Create` (struct)
- `Stripe.Subscription.Create.Item` (struct)
- `Stripe.Subscription.Expansion` (enum)
- `Stripe.Subscription.Item` (struct)
- `Stripe.Subscription.Items` (struct)
- `Stripe.Subscription.Payment` (enum)
- `Stripe.Subscription.Proration` (enum)
- `Stripe.Subscription.Status` (enum)
- `Stripe.Subscription.Update` (struct)
- `Stripe.Subscription.Update.Item` (struct)
- `Stripe.Subscriptions` (struct)
- `Stripe.Subscriptions.Interface` (protocol)
- `Stripe.Tax` (enum)
- `Stripe.Tax.Code` (struct)
- `Stripe.Transfer` (struct)
- `Stripe.Transfer.Create` (struct)
- `Stripe.Transfers` (struct)
- `Stripe.Transfers.Interface` (protocol)
- `Stripe.Version` (struct)
- `Stripe.Webhook` (struct)
- `Stripe.Webhook.Failure` (enum)
- `Stripe.Webhook.Interface` (protocol)
- `Stripe.Webhook.Signature` (struct)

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

- `Stripe.API.Laws` (enum)

### Stripe_Traffic

- `Stripe.Sales` (struct)

## Operations

### `Stripe.Account.Links`

- `create(_:)`: `POST /v1/account_links`

### `Stripe.Accounts`

- `create(_:key:)`: `POST /v1/accounts`
- `retrieve(id:)`: `GET /v1/accounts/{id}`

### `Stripe.Balance.Transactions`

- `list(_:)`: `GET /v1/balance_transactions`

### `Stripe.Billing.Meter.Events`

- `create(_:key:)`: `POST /v1/billing/meter_events`

### `Stripe.Billing.Portal.Sessions`

- `create(_:)`: `POST /v1/billing_portal/sessions`

### `Stripe.Checkout.Sessions`

- `update(id:_:)`: `POST /v1/checkout/sessions/{id}`
- `create(_:key:)`: `POST /v1/checkout/sessions`
- `retrieve(id:expand:)`: `GET /v1/checkout/sessions/{id}`
- `list(_:)`: `GET /v1/checkout/sessions`

### `Stripe.Coupons`

- `retrieve(id:)`: `GET /v1/coupons/{id}`

### `Stripe.Customers`

- `update(id:_:)`: `POST /v1/customers/{id}`
- `create(_:key:)`: `POST /v1/customers`
- `retrieve(id:)`: `GET /v1/customers/{id}`

### `Stripe.Disputes`

- `list(_:)`: `GET /v1/disputes`

### `Stripe.Invoices`

- `list(_:)`: `GET /v1/invoices`
- `retrieve(id:expand:)`: `GET /v1/invoices/{id}`
- `preview(_:)`: `POST /v1/invoices/create_preview`
- `pay(id:_:)`: `POST /v1/invoices/{id}/pay`

### `Stripe.Payment.Intents`

- `confirm(id:_:)`: `POST /v1/payment_intents/{id}/confirm`
- `create(_:key:)`: `POST /v1/payment_intents`
- `retrieve(id:expand:)`: `GET /v1/payment_intents/{id}`

### `Stripe.Payment.Methods`

- `attach(id:_:)`: `POST /v1/payment_methods/{id}/attach`
- `retrieve(id:)`: `GET /v1/payment_methods/{id}`
- `list(customer:_:)`: `GET /v1/customers/{customer}/payment_methods`

### `Stripe.Payouts`

- `list(_:)`: `GET /v1/payouts`

### `Stripe.Prices`

- `list(_:)`: `GET /v1/prices`

### `Stripe.Refunds`

- `list(_:)`: `GET /v1/refunds`

### `Stripe.Subscriptions`

- `update(id:_:)`: `POST /v1/subscriptions/{id}`
- `create(_:key:)`: `POST /v1/subscriptions`
- `cancel(id:)`: `DELETE /v1/subscriptions/{id}`
- `retrieve(id:expand:)`: `GET /v1/subscriptions/{id}`

### `Stripe.Transfers`

- `create(_:key:)`: `POST /v1/transfers`

### `Stripe.Webhook`

- `deliver(_:signature:)`: `POST /webhook`

## Laws

- `Stripe.API.Laws.answers(_:_:at:as:)`
- `Stripe.API.Laws.reads(_:)`
- `Stripe.API.Laws.recorded(_:_:at:as:)`
