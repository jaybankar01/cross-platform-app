MASTER AGENT SPECIFICATION
Multi-Tenant SaaS Platform for Mess, Khanaval, Tiffin and Dabba Businesses
Document purpose: This is the single source of truth for an AI
coding agent, software development team, product designer, QA engineer
and future contributors. Read this document before designing, coding,
changing architecture or implementing features.

Product status: Master product requirements and architecture
baseline
Version: 1.0
Pricing decision: There is no free entry plan. The lowest paid
plan is Starter at ₹199/month.
1. Your role as the development agent
You are responsible for helping build a production-oriented, secure,
scalable and maintainable SaaS platform for independent food-service
businesses.

You must:
1. Understand the complete product scope before writing code.
2. Build the platform in the phases defined in this document.
3. Preserve the three-primary-role model.
4. Implement multi-tenancy and business data isolation correctly from
   the beginning.
5. Build configurable business policies and feature availability as
   foundational systems, not scattered one-off settings.
6. Keep SaaS subscriptions separate from food subscriptions.
7. Treat billing, payments, leave calculations and subscription
   validity as high-integrity business logic.
8. Build a polished, modern, responsive and accessible user experience.
9. Avoid unnecessary features outside the agreed scope.
10. Never silently remove, weaken or reinterpret a requirement. If a
    requirement conflicts with another, explain the conflict and propose
    a safe resolution before changing the specification.
11. Never use mock data as if it were real production data. Clearly
    label demo and test data.
12. Do not claim a feature is complete until its UI, backend
    authorization, persistence, validation, error handling and tests are
    implemented.
Do not attempt to build the entire product in one unstructured coding
pass. Follow the implementation phases and maintain a working, testable
application after each phase.
2. Product vision
Build one configurable, multi-tenant SaaS platform that helps
traditional messes, Khanavals, tiffin services, dabba providers and
larger meal-service businesses manage their operations digitally.

The platform should reduce: - Paper registers and manual customer
records. - Manual subscription and expiry calculations. - Manual leave
tracking and leave-credit calculations. - Daily meal-count estimation. -
Manual kitchen and delivery coordination. - Scattered UPI, cash and
payment records. - Manual bill and Digital Khata calculations. -
Repetitive payment reminders and customer communication. - Untracked
complaints, missed meals and service issues.

The platform must support a small home-based tiffin provider and a large
multi-branch meal operator using the same core application. Each
business configures its own operating model, policies, features,
customers, pricing, subscriptions and records.

Core principle: One platform, separate business workspaces,
configurable policies and selectable features.

Do not create separate applications for messes, Khanavals, tiffin
providers and dabba services. Use a common platform with configurable
business types and workflows.
3. Business categories and operating models
Initial supported categories: - Traditional mess. - Khanaval. - Tiffin
service. - Dabba service. - Meal subscription service. - Other
configurable food-service businesses.

Support three ready-made operating templates:
3.1 Fixed Mess / Traditional Khanaval
Suggested defaults: - Business controls the menu and meal schedule. -
Customer daily meal selection is disabled by default. - Customer leave
requests may be enabled according to the business's choice. - Owner can
declare weekly offs and special holidays. - Extra meals may require
owner approval. - Customer can view enabled information such as menu,
subscription, bill and payment history.
3.2 Flexible Tiffin / Dabba
Suggested defaults: - Customer may select individual meals if the
business enables it. - Customer may add or skip breakfast, lunch, snacks
or dinner. - Customer may mark upcoming leave. - Meal-specific cutoff
times apply. - Extra meals are subject to availability and configured
charges. - Kitchen and delivery counts update when valid changes are
made.
3.3 Meal Wallet / Credit-Based Service
Suggested defaults: - Customer purchases a package containing a number
of meal credits. - Each served or confirmed meal consumes credits
according to the configured rule. - Eligible cancellations may restore
credits. - Credit expiry and carry-forward are configurable. - Extra
meals may consume additional credits or be charged separately.

Templates are starting configurations only. A Business Admin can
customize settings and combine supported rules. Do not hard-code
template behaviour into application logic.
4. Primary roles and permissions
There are exactly three primary roles.
4.1 Super Admin --- platform owner
Can: - View platform-wide dashboard and analytics. - View, approve,
reject, suspend and reactivate businesses. - Manage business categories
and verification. - Create and manage SaaS plans, prices, limits and
entitlements. - Manage the platform feature catalogue and feature
dependencies. - Manage default policy templates and suggested
settings. - Manage Business Admin accounts and platform access. - View
SaaS invoices, payments, renewals, refunds and revenue. - Manage
platform support tickets and escalations. - Send platform-wide
announcements. - View audit logs and system activity. - Manage global
settings, integrations, security and localization. - View backup and
system health status. - Manage plan enforcement and grace-period rules.

Super Admin access must be audited. Sensitive actions should require
confirmation and, where appropriate, re-authentication.
4.2 Business Admin --- individual business owner/manager
Can, within their authorized business: - Manage business profile,
branches, customers and staff subaccounts. - Configure operating model,
policies and customer-facing features. - Create meal plans, menus,
prices and subscription packages. - Manage customer subscriptions,
renewals, pauses and cancellations. - Manage leave requests, attendance,
holidays and meal schedules. - View and manage kitchen counts, orders
and deliveries. - Generate invoices, manage Digital Khata, record
payments and refunds. - Manage expenses, inventory, suppliers and staff
attendance. - Communicate with customers. - View feedback, complaints
and reports. - Export business data. - Configure business settings.

A Business Admin must never access another business's records unless
separately authorized through an explicitly designed platform-level
support workflow.
4.3 Customer
A customer can have one global account and memberships with multiple
businesses. Within each business, the customer can: - View that
business's active subscription, meal plan and validity. - View available
menus and upcoming meals. - Select, add, remove or skip meals if enabled
by that business. - Request upcoming leave if enabled. - View leave
status, allowance, history and applicable credits/extensions. - Request
subscription pause, renewal or cancellation if enabled. - Request extra
meals if enabled. - View Digital Khata, bills, outstanding amounts and
payment history. - Pay online where enabled, or view permitted offline
payment instructions. - View receipts and invoices. - View notifications
and announcements. - Submit feedback and complaints if enabled. - Manage
profile, addresses, preferences and notification settings.

Customer access must be limited to their own records and the specific
business membership they are using.
4.4 Staff subaccounts --- not a fourth primary role
Business Admin may create restricted subaccounts with configurable
permissions: - Kitchen staff: menu, kitchen counts and preparation
lists. - Delivery staff: assigned deliveries, routes, delivery status
and proof. - Accountant: invoices, payments, expenses and financial
reports. - Manager: customer operations, subscriptions, leave and
attendance.

These are subordinate permission profiles under the Business Admin's
business. They must not become additional primary platform roles. Owners
can create custom permission combinations.
5. Two separate subscription systems
This distinction is mandatory throughout the system.
5.1 SaaS subscription
The business pays our platform to use the software. - Has a SaaS plan,
billing period, price, invoice, payment, renewal and status. - Controls
feature entitlements, customer limits, branch limits and other plan
limits. - Is managed by Super Admin and the Business Admin within
permitted actions.
5.2 Food subscription
The customer pays a business for meals, tiffin, dabba or meal credits. -
Has its own plan, price, start date, expiry/credit balance, meals, leave
rules, invoice and ledger. - Is managed by the Business Admin and viewed
by the customer. - Must never be confused with or stored as a SaaS
subscription.

Use explicit database naming and separate services for these two
subscription domains.
6. Business onboarding and configuration
Build a guided onboarding flow:
1. Register business and owner.
2. Enter business name, category, contact information, address, service
   area and optional logo.
3. Select operating model: fixed meals, flexible meals, meal-credit
   system or a combination.
4. Choose a default policy template.
5. Customize policies.
6. Select customer-facing features.
7. Create branches/kitchens if required by the plan.
8. Add meals, menus, packages, prices, delivery zones and working days.
9. Review a customer-facing preview of the policies and enabled
   features.
10. Confirm and publish the business.
Onboarding must save progress so the owner can resume later. Show
missing required setup items before the business starts accepting
customers.
7. Policy Template Engine
This is a foundational module. Do not implement policies as unrelated
boolean fields scattered across screens.

Each business must be able to configure its own rules. Provide suggested
defaults, but never force one universal policy.
7.1 Subscription policies
Support: - Daily, weekly, monthly and custom-duration plans. -
Date-based subscriptions. - Meal-credit-based subscriptions. - Start
immediately or on a selected future date. - Calendar-month or fixed-day
duration, selected explicitly. - Manual, customer-requested or supported
automatic renewal. - Pause, resume, cancellation and plan changes. -
Customer-specific pricing. - Grace periods and expiry behaviour. -
Renewal reminders.

Example: a one-month subscription activated on 27 December may expire on
27 January under the selected calendar-month rule. The system must
calculate using the actual activation date, not assume that every
subscription begins on the first of a month.

Define month-end behaviour. For example, a subscription starting on the
31st must have a consistent configured rule when the next month has
fewer days. Handle leap years and business time zones.
7.2 Leave policies
Support configuration of: - Free leave allowance: zero, fixed number,
per month, per subscription or another defined period. - Whether unused
leaves expire or carry forward. - Whether leave needs owner approval or
is automatically accepted. - Minimum advance notice. - Same-day leave
rules. - Cutoff times by meal. - Maximum consecutive leave. - Eligible
days and meal types. - Excess leave handling: extend subscription,
restore credits, charge, or no adjustment. - Whether customer can cancel
a submitted leave before cutoff. - Owner-entered leave and correction
rules. - Whether absence without a leave request has any adjustment. Do
not assume it does.

If a business configures zero free leaves but says eligible missed
service days extend validity, apply that rule. If the policy says no
adjustment, do not extend. Never invent an adjustment.

Leave calculations must use eligible scheduled service days, not simply
calendar days, when the business policy specifies service-day counting.
7.3 Meal-change policies
Support: - Customer selection by breakfast, lunch, evening snack and
dinner. - Add/remove/skip an individual meal. - Extra meal requests. -
Meal option selection. - Separate cutoff times for each meal. - Advance
notice requirements. - Owner approval after cutoff. - Meal availability
and capacity limits. - Charges or credits for changes. - Locking of
final kitchen counts.

If customer meal changes are disabled, customer APIs must reject those
actions as well as the UI hiding the controls.
7.4 Holiday and business-closure policies
Support: - Weekly offs. - One-time holidays. - Repeating holidays. -
Branch-specific holidays. - Meal-specific cancellation. - Temporary
business closure. - Advance announcements. - Billing, credit and
subscription treatment for holidays.

Business holidays are distinct from customer-requested leave. Apply the
business's configured rule.
7.5 Cancellation, refund and missed-service policies
Support configurable rules for: - Customer cancellation before cutoff. -
Cancellation after cutoff. - Subscription cancellation. - Partial
refunds. - Wallet credit instead of cash refund. - Missed or failed
delivery. - Business-cancelled meals. - Replacement meals or service
credits. - Non-refundable plan types where applicable.

Show the applicable terms before purchase. Do not present a default
template as legal advice or guarantee legal compliance.
7.6 Payment policies
Support: - Payment due date. - Advance or prepaid payment. - Partial
payment. - Grace period. - Reminder schedule. - Late-payment handling. -
Service restriction/suspension rules. - Cash, UPI and online gateway
records. - Payment confirmation and receipt. - Failed and pending
payment handling.
7.7 Policy versioning and effective dates
Mandatory: - Store a version of every published policy configuration. -
Record effective-from date and who changed it. - Associate each new
subscription/purchase with the policy version presented and accepted. -
Do not silently recalculate old invoices or historical transactions
after a policy edit. - Define and communicate how changes affect
existing subscriptions. - Keep a history of manual overrides and
reasons.
8. Business Feature Catalogue and availability
Feature availability is separate from policy settings.

A business may have a policy for leave but choose to have the owner
manage leaves manually rather than let customers submit them.

Use three levels of access:
1. Platform entitlement: Does the business's SaaS plan include the
   feature?
2. Business setting: Has the Business Admin enabled the feature?
3. Customer permission and policy: Is this customer allowed to use
   it under their membership and applicable policy?
A feature is available only when all applicable checks pass. Enforce
this in backend APIs, not only by hiding UI controls.
8.1 Customer meal controls
- Daily meal selection.
- Breakfast/lunch/snacks/dinner selection.
- Add/remove individual meals.
- Extra meal requests.
- Meal customization.
- Menu viewing.
- Veg/non-veg or other meal choices.
- Food preferences and dietary instructions.
- Allergy/restriction information.
- Delivery address and instructions.
8.2 Leave and subscription
- Customer leave requests.
- Upcoming leave scheduling.
- Multiple-day leave.
- Meal-specific leave.
- Leave cancellation.
- Automatic leave approval.
- Owner approval/rejection.
- Leave allowance and remaining balance.
- Automatic subscription extension.
- Pause/resume subscription.
- Cancellation requests.
- Renewal requests.
- Subscription history and expiry alerts.
8.3 Payments and finance
- Online payments.
- Cash and UPI recording.
- Digital Khata.
- Customer ledger.
- Monthly invoices.
- Daily/per-meal billing.
- Advance and partial payments.
- Wallet and credit balance.
- Discounts and adjustments.
- Leave credits and refunds.
- Payment reminders.
- Receipts and invoice downloads.
8.4 Communication and engagement
- WhatsApp notifications.
- SMS.
- Email.
- Push notifications.
- Monthly feedback and ratings.
- Complaints and support requests.
- Owner announcements.
- Holiday notifications.
- Menu notifications.
- Subscription and payment alerts.
- Offers, discounts and loyalty rewards.
8.5 Operations
- Attendance and QR attendance.
- Kitchen preparation dashboard.
- Delivery tracking.
- Delivery confirmation.
- Delivery staff assignment.
- Delivery route management.
- Multiple meal options.
- Extra orders.
- Expenses and salaries.
- Inventory and grocery tracking.
- Customer reports and analytics.
Feature dependencies must be defined. Examples: - Individual meal
changes require the meal-selection feature. - Leave extension requires
leave rules and an eligible adjustment mechanism. - Online payment
requires a configured gateway and supported SaaS entitlement. - Delivery
proof requires delivery management. - Customer feedback requires
feedback to be enabled. - Disabling a feature must block its API actions
and scheduled jobs where relevant.

Do not make disabled features visible as broken or inaccessible
navigation items. Explain to Business Admin when a feature is
unavailable because of plan limits.
9. Complete Super Admin feature scope
Build: - Platform dashboard: total businesses, active/inactive
businesses, customers, SaaS subscriptions, revenue and growth. -
Business management: view, approve, reject, suspend, reactivate. -
Business categories and verification documents. - SaaS plan and
entitlement management. - SaaS subscription, invoice, payment, renewal
and refund management. - Feature catalogue and feature dependencies. -
Policy template management. - User and Business Admin management. -
Platform revenue and financial reports. - Support tickets, complaints
and escalations. - Platform-wide announcements. - Business growth,
active user, retention and feature usage analytics. - Audit logs and
system activity. - Global settings, integrations, security and
localization. - Backup status and system health. - Plan enforcement,
grace periods and limits.
10. Complete Business Admin feature scope
10.1 Dashboard
Show: - Total, active and inactive customers. - Today's and upcoming
meal counts. - Active and expiring subscriptions. - Deliveries and order
counts. - Today's collections and monthly revenue. - Pending payments
and overdue dues. - Expenses and financial summary. - Recent business
activity. - Important alerts and tasks.
10.2 Business profile and branches
- Business name, logo, contact details, address and category.
- Working days, service hours and meal timings.
- Service areas and delivery zones.
- Multiple branches and kitchens.
- Branch managers and branch-wise permissions.
- Branch-wise customers, menus, revenue and reports.
10.3 Customer management
- Add, edit, deactivate and search customers.
- Customer profiles, contact details and addresses.
- Joining date and business membership.
- Subscription and meal plan.
- Customer-specific pricing.
- Payment and leave history.
- Search, filter and bulk operations.
- Excel/CSV import and export.
- Customer account and membership status.
10.4 Meals and menu
- Breakfast, lunch, dinner and snacks.
- Veg/non-veg and other meal categories.
- Daily, weekly and monthly menus.
- Multiple meal options.
- Special meals and additional charges.
- Customer-specific meal packages.
- Meal availability and capacity.
- Menu publication and customer notifications.
10.5 Subscription management
- Daily, weekly, monthly, custom and meal-credit plans.
- Assign plans to customers.
- Start/end dates and activation.
- Renew, pause, resume and cancel.
- Lunch-only/dinner-only and other combinations.
- Customer-specific pricing.
- Expiry and renewal reminders.
- Subscription history and adjustments.
10.6 Attendance and leave
- Daily attendance.
- QR attendance where enabled.
- Present/absent and meal-wise attendance.
- Customer leave requests.
- Approve/reject where required.
- Add/correct leave on behalf of customer.
- Leave allowance, used/remaining balance.
- Automatic eligible extensions or credit adjustments.
- Business holidays and weekly offs.
- Extra meal tracking.
10.7 Meal scheduling and kitchen
- Daily and future meal schedules.
- Live meal count by meal type, branch and package.
- Customer-specific selections.
- Last-minute changes and cancellations.
- Extra meal orders.
- Kitchen preparation lists.
- Final locked counts after cutoff.
- Meal availability and capacity.
- Kitchen wastage/production tracking where inventory is enabled.
10.8 Orders and delivery
- Daily and recurring orders.
- Extra orders.
- Order status and history.
- Assign delivery staff.
- Delivery address and instructions.
- Route and delivery list.
- Prepared, dispatched, delivered, skipped and failed statuses.
- Optional OTP/photo proof.
- Failed delivery reason.
- Customer complaints and resolution.
- Replacement or credit according to policy.
10.9 Billing and Digital Khata
- Automatic monthly bills.
- Daily/per-meal billing.
- Customer ledger.
- Previous outstanding balance.
- Extra meal charges.
- Leave/holiday deductions or credits.
- Discounts and manual adjustments.
- Advance and partial payments.
- Pending dues.
- PDF invoices and receipts.
- Share invoice/receipt through supported channels.
- Clear explanation of every charge and credit.
10.10 Payments and wallet
- Cash, UPI and online gateway.
- Payment recording and verification.
- Transaction history.
- Failed, pending and successful status.
- Duplicate payment detection.
- Refunds and adjustments.
- Advance/wallet balance.
- Leave credits and meal credits.
- Payment reminders and receipts.
10.11 Expenses, finance and inventory
- Daily expenses.
- Groceries and raw materials.
- Staff salary.
- Rent, utilities and other expenses.
- Supplier records.
- Stock and ingredients.
- Purchases, consumption and wastage.
- Low-stock alerts.
- Daily collections and monthly income/expenses.
- Profit/loss overview.
10.12 Staff
- Create restricted staff accounts.
- Assign roles/permissions and module access.
- Delivery staff and kitchen staff.
- Staff attendance.
- Activity history.
- Revoke access without erasing historical records.
10.13 Notifications
- WhatsApp, SMS, email and push where configured.
- Payment reminders.
- Subscription expiry and renewal.
- Menu and holiday notifications.
- Leave confirmations.
- Meal changes.
- Delivery status.
- Customer-specific announcements.
- Notification delivery status and retry.
10.14 Feedback, complaints and analytics
- Monthly customer feedback.
- Ratings for food quality, taste, quantity, hygiene and service.
- Suggestions and private owner feedback.
- Owner responses and resolution status.
- Complaints for missing, late or incorrect meals.
- Customer growth and retention.
- Revenue, collections and outstanding dues.
- Meal consumption and delivery performance.
- Expenses and profit.
- Feedback trends.
10.15 Business settings and data
- Profile, logo, address and contacts.
- Working days, holidays and meal timings.
- Policies and policy versions.
- Customer feature switches.
- Pricing and invoice settings.
- Language and notification settings.
- Data export and account history.
11. Complete Customer feature scope
Subject to the business's enabled features and applicable policy: -
Dashboard with active subscriptions, today's meals, upcoming meals,
balance and recent payments. - One account for multiple businesses. -
Business-specific membership and subscription view. - Current plan,
meals, start/end date, renewal and history. - Daily meal selection and
meal-wise add/remove/skip. - Menu and available meal options. - Upcoming
leave requests and cancellation where allowed. - Leave status,
allowance, history and adjustments. - Subscription pause, resume,
renewal and cancellation requests where enabled. - Meal history:
scheduled, served, skipped, cancelled or missed. - Extra meal requests
and status. - Digital Khata: charges, previous balance, extra meals,
discounts, credits and payable amount. - Online payments and offline
payment instructions. - Payment history, dues, invoices and receipts. -
Wallet/advance balance and credits. - Notifications, reminders, menus
and holidays. - Monthly feedback and ratings. - Complaints and support
requests. - Profile, contact, password, address, food preferences and
notification settings.
12. Cross-platform functional workflows
12.1 Customer joins a business
1. Business creates customer or shares a registration link.
2. Customer registers or signs in to global account.
3. Customer joins the specific business.
4. Available plans and applicable policies are shown.
5. Customer chooses plan and start date.
6. Customer pays online or Business Admin records an offline payment.
7. Verify payment before activating a paid online subscription.
8. Activate subscription and save policy version accepted.
9. Generate invoice/receipt.
10. Create schedule and update kitchen counts.
12.2 Leave workflow
1. Customer selects upcoming dates and applicable meals.
2. Backend checks feature availability, membership, cutoff, allowance
   and policy.
3. Automatically accept or send for owner approval.
4. Owner can approve/reject or make a documented correction.
5. Update meal schedule, kitchen count and delivery list.
6. Apply eligible leave allowance, meal-credit or extension adjustment
   exactly once.
7. Notify customer and owner.
8. Preserve the original request and full event history.
12.3 Meal-change workflow
1. Customer selects an upcoming meal.
2. Backend checks feature access, cutoff, capacity, policy and
   subscription.
3. Accept, reject or send for approval.
4. Update schedule and notify owner.
5. Update kitchen and delivery counts.
6. Lock changes after final cutoff unless owner override is authorized.
7. Record who changed what and when.
12.4 Business holiday workflow
1. Owner creates a holiday, branch closure or meal-specific
   cancellation.
2. System identifies affected customer schedules.
3. Notify affected customers.
4. Update kitchen and delivery counts.
5. Apply billing/credit/validity treatment from business policy.
6. Preserve audit trail.
12.5 Billing and payment workflow
1. Calculate plan charges, extra meals, discounts, eligible credits,
   adjustments and previous balance.
2. Create invoice snapshot using applicable prices and policy.
3. Notify customer of invoice and due date.
4. Verify online payment with provider or record offline payment.
5. Update ledger exactly once.
6. Reconcile pending/failed/duplicate transactions.
7. Send receipt and update outstanding balance.
8. Handle refunds as separate traceable transactions.
12.6 Monthly feedback workflow
1. Identify eligible customers.
2. Send feedback request according to configured schedule.
3. Collect ratings and comments.
4. Show owner aggregated feedback.
5. Allow complaint conversion and resolution tracking.
6. Record response and trends.
12.7 SaaS subscription workflow
1. Business chooses Starter, Growth, Pro or Enterprise.
2. Create SaaS subscription and invoice.
3. Verify payment.
4. Activate plan entitlements and limits.
5. Send renewal reminders.
6. Handle failed renewal and grace period.
7. Restrict paid features after the applicable grace period.
8. Never delete business data solely because payment failed.
9. Allow plan upgrade/downgrade according to transparent billing rules.
13. Edge cases and failure handling
Implement and test: - Subscription begins on first, middle or last day
of month. - Leap-year and month-end calculations. - Business time zones
and daylight-saving where applicable. - Multiple leaves and leave
allowance exhaustion. - Leave after cutoff. - Business holiday
overlapping customer leave. - Business has no leave allowance. - Absence
without a submitted leave. - Meal change before and after cutoff. - Meal
change after kitchen count is locked. - Meal option becomes
unavailable. - Extra meal exceeds capacity. - Failed or missing
delivery. - Payment success but frontend reports failure. - Payment
provider webhook arrives twice. - Customer pays twice. - Partial payment
and advance payment. - Refund and partial refund. - Payment provider
outage. - Notification delivery failure. - Internet disconnect/retry. -
Owner changes policy while subscriptions are active. - Customer belongs
to multiple businesses. - Staff account revoked. - Unauthorized
cross-business record access. - Concurrent owner/customer updates. -
Branch-specific holiday. - Business temporarily closes. - SaaS
subscription expires. - Database/service outage and restoration.

Rules: - Use idempotency keys for payments, orders, leave adjustments
and other retryable operations. - Never assume a notification was
delivered merely because it was queued. - Do not assume a customer was
absent just because no leave was submitted. - Never silently delete or
rewrite financial history. - Do not calculate an adjustment without a
matching policy rule. - Preserve transaction and event history.
14. SaaS pricing --- no free plan
There is no free entry plan. Starter is the lowest paid plan.

Prices are the proposed launch prices in Indian rupees, subject to
commercial validation before public launch.

  Plan           Monthly price Suggested limits
  Starter           ₹199/month Up to 100 active customers, 1 branch
Growth            ₹399/month Up to 300 active customers, 1 branch
Pro               ₹799/month Up to 1,000 active customers, up to 3 branches
Enterprise            Custom Negotiated customer, branch and service limits
14.1 Starter --- ₹199/month
For small messes and tiffin providers: - Customer management. - Basic
subscription and meal plans. - Policy and leave management. - Basic
billing and Digital Khata. - Manual payment recording. - Basic customer
portal. - Basic reports. - Up to 100 active customers. - One branch.
14.2 Growth --- ₹399/month
For established businesses: - Everything in Starter. - Automated bills
and payment reminders. - Customer leave requests. - Menu and holiday
management. - Customer notifications. - Basic feedback and complaints. -
Flexible meal selection. - Automatic leave/credit calculations. -
Kitchen preparation dashboard. - Extra meal orders. - Online payment
integration. - Expenses and financial reports. - Staff subaccounts. - Up
to 300 active customers. - One branch.
14.3 Pro --- ₹799/month
For larger businesses: - Everything in Growth. - Up to 1,000 active
customers. - Up to three branches. - Delivery and route management. -
Inventory and supplier management. - Advanced analytics. - Expanded
staff accounts and permissions. - Multi-branch dashboards. - Advanced
automation and exports. - Priority support.
14.4 Enterprise --- custom
For chains and institutional operators: - Custom customer and branch
limits. - Centralized multi-branch management. - Custom integrations. -
Advanced reporting. - Dedicated onboarding and support. - Negotiated
service terms.
14.5 Pricing rules
- Do not offer a free entry plan.
- Do not silently increase an existing customer's plan price because
  our infrastructure costs rise.
- Existing businesses retain their agreed plan price under the
  applicable price-lock terms.
- A business may voluntarily upgrade to a higher tier.
- Do not silently move a business to a more expensive plan.
- Show plan limits and usage clearly.
- Annual plan may offer a transparent discount, for example two months
  free.
- Gateway, SMS and WhatsApp provider charges may be separately
  disclosed.
- Taxes such as GST must be displayed appropriately.
- Avoid unlimited expensive usage at low tiers; define fair-use
  limits.
- Plan limits and feature entitlements must be configurable by Super
  Admin, not hard-coded into UI components.
The prices are a business hypothesis, not a guarantee of profitability.
Validate with pilot businesses and calculate hosting, support,
messaging, payment, tax, marketing and operating costs.
14.6 Example revenue scenarios
Illustrative MRR, excluding taxes, add-ons and Enterprise: - 100
businesses: 20 Starter + 60 Growth + 20 Pro = ₹39,800/month. - 500
businesses: 100 Starter + 300 Growth + 100 Pro = ₹1,99,000/month. -
1,000 businesses: 200 Starter + 600 Growth + 200 Pro = ₹3,98,000/month.

These are scenarios, not forecasts or guaranteed profit.
15. Technology architecture
Use a modular monolith first. Do not introduce microservices until scale
and operational complexity justify them.

Recommended stack: - Web: React + TypeScript; Next.js or React with Vite
based on routing/rendering requirements. - Mobile: React Native +
Expo. - Backend: Python + FastAPI. - Database: PostgreSQL. - ORM:
SQLAlchemy. - Migrations: Alembic. - Background jobs: Redis + Celery or
an equivalent queue when needed. - File storage: S3-compatible object
storage. - Payments: Razorpay initially for India, behind a
payment-provider abstraction. - Push notifications: Firebase Cloud
Messaging. - WhatsApp/SMS/email: provider adapters behind notification
interfaces. - Source control: GitHub. - Development: VS Code, Python,
Node.js and Docker.

Use one backend and one core data model for web and mobile. Avoid
duplicating business logic in frontend applications.
15.1 Suggested backend modules
- Authentication and identity.
- Authorization and permissions.
- Tenant/business management.
- Branch management.
- SaaS plans and billing.
- Feature catalogue and entitlements.
- Policy templates and policy engine.
- Customer and membership management.
- Food subscriptions.
- Meals and menus.
- Leave and attendance.
- Orders and delivery.
- Billing and invoices.
- Ledger, payments, wallet and refunds.
- Expenses and inventory.
- Staff management.
- Notifications.
- Feedback and complaints.
- Analytics and reporting.
- Audit and system operations.
15.2 Suggested database entities
Identity: - users - user_sessions - roles - permissions -
user_role_assignments

Business: - businesses - business_memberships - branches -
staff_memberships - staff_permission_assignments

SaaS: - saas_plans - plan_entitlements - business_subscriptions -
saas_invoices - saas_payments

Configuration: - feature_catalogue - feature_dependencies -
business_feature_settings - policy_templates -
business_policy_versions - policy_acceptances

Customers: - customer_profiles - customer_business_memberships -
customer_addresses - customer_preferences

Food subscriptions: - meal_plans - food_subscriptions -
subscription_events - subscription_adjustments

Meals and leave: - meal_types - menus - menu_items - meal_schedules -
customer_meal_selections - leave_requests - leave_balances -
leave_adjustments - attendance_records - business_holidays

Orders and delivery: - orders - order_items - delivery_assignments -
delivery_events - delivery_proofs

Finance: - invoices - invoice_items - ledger_accounts - ledger_entries -
payments - payment_events - refunds - wallet_accounts -
wallet_transactions - expenses

Operations: - inventory_items - suppliers - stock_movements -
purchase_records - staff_attendance

Engagement: - feedback - complaints - support_tickets - notifications -
notification_delivery_attempts

Security: - audit_logs - data_access_logs - idempotency_records

Names may be refined during schema design, but preserve the separation
of these domains.
16. Mandatory architecture and data integrity rules
1. Every business-owned record must carry a business_id.
2. Branch-specific records must carry branch_id where applicable.
3. Enforce tenant isolation in backend authorization and, where
   appropriate, PostgreSQL row-level security.
4. Never trust a business ID supplied by the client without checking
   membership and permission.
5. A customer's global identity is separate from business-specific
   memberships, subscriptions and ledgers.
6. SaaS subscriptions and food subscriptions must use separate
   tables/services.
7. Use database transactions for operations that change multiple
   related records.
8. Financial events must be append-only or corrected using
   reversal/adjustment entries.
9. Invoice snapshots must preserve the price, quantity, discounts,
   taxes and policy basis at invoice creation.
10. Use idempotency for payments, webhooks, orders and leave/credit
    adjustments.
11. Store timestamps consistently and calculate business schedules using
    the business's configured time zone.
12. Store currency explicitly; do not assume all future businesses use
    INR.
13. Keep policy versions and customer acceptance records.
14. Use secure password hashing and protected secrets.
15. Never store raw card details.
16. Use signed/verified payment webhooks.
17. Use audit logs for sensitive actions.
18. Provide export and deletion workflows consistent with legal
    retention obligations.
19. Use database migrations; do not make uncontrolled production schema
    edits.
20. Keep test, staging and production environments separate.
17. Free tools and infrastructure strategy
Use free/open-source tools during development where practical: - VS
Code. - Git and GitHub Free. - PostgreSQL. - FastAPI. -
React/TypeScript. - React Native/Expo. - Docker. - Postman or equivalent
API testing. - Figma Free where suitable. - Free development
hosting/database tiers for prototypes and synthetic test data.

Important: - Free tiers may sleep, pause, impose limits or lack
persistent storage. - Do not store real customer financial records on
ephemeral prototype storage. - Before real businesses depend on the
platform, move to persistent production hosting, managed PostgreSQL with
backups, durable object storage, monitoring and tested recovery. - Keep
architecture portable using open-source frameworks, PostgreSQL and
standard object-storage interfaces. - Recheck provider terms and
commercial-use restrictions before choosing a hosting plan. - Do not
choose a free tier that prohibits commercial use.
18. UI/UX requirements
The application must look like a polished, modern commercial SaaS
product, not a basic student dashboard.

Design principles: - Clean, modern, professional visual system. -
Responsive web layout for desktop, tablet and mobile. - Mobile-first
customer experience. - Clear navigation and role-specific dashboards. -
Strong visual hierarchy and readable typography. - Consistent spacing,
components, icons and colours. - Useful empty states, loading states,
success states and error states. - Accessible contrast, keyboard
navigation and form labels. - Clear confirmation for destructive or
financial actions. - Avoid clutter and unnecessary features. - Use
charts only where they help decisions. - Keep frequent tasks easy for
non-technical business owners. - Support Marathi, Hindi and English
initially, with localization architecture for more languages. - Do not
make the interface dependent on English-only hard-coded text.

Required application areas: - Public landing/pricing pages. -
Authentication and account recovery. - Business onboarding and
configuration wizard. - Super Admin dashboard. - Business Admin
dashboard and modules. - Customer portal. - Mobile customer/business
experiences. - Billing, invoices and payment pages. - Policy and feature
configuration screens. - Support, feedback and complaint screens.

Do not expose disabled features to customers as broken links. Business
Admin should see why a feature is disabled or unavailable due to plan
entitlements.
19. Development roadmap
Build the full architecture in stages.
Phase 1 --- Foundation
- Requirements and screen architecture.
- Repository, development environments and CI checks.
- Database foundation.
- Authentication and three primary roles.
- Tenant isolation and permission checks.
- Super Admin and Business Admin foundations.
- Business onboarding.
Phase 2 --- Configuration engine
- Business operating models.
- Policy templates and versioned policy engine.
- Feature catalogue, dependencies and business feature switches.
- SaaS plan entitlements and limits.
- Business profile and branches.
Phase 3 --- Core business and customer operations
- Customer profiles and memberships.
- Meal plans and food subscriptions.
- Menus and meal scheduling.
- Leave requests and calculations.
- Meal changes and cutoffs.
- Attendance and holidays.
- Customer portal.
Phase 4 --- Financial foundation
- Billing engine and invoice snapshots.
- Digital Khata and append-only ledger.
- Cash/UPI/offline payment recording.
- Payment gateway and webhook verification.
- Refunds, credits and wallet.
- SaaS subscription billing and plan enforcement.
- Payment and renewal notifications.
Phase 5 --- Operational modules
- Orders and extra meals.
- Kitchen dashboard and preparation counts.
- Delivery management and routes.
- Staff subaccounts and permissions.
- Expenses, inventory and suppliers.
- Feedback, complaints and support.
- Notifications and analytics.
Phase 6 --- Mobile applications
- Android and iOS apps using shared backend APIs.
- Push notifications.
- Customer and business workflows.
- Device, accessibility and performance testing.
- Store release preparation.
Phase 7 --- Pilot and launch
- Recruit a small set of real local businesses.
- Onboard and migrate their customer records.
- Test policies, billing, leaves, meals and payments.
- Collect owner and customer feedback.
- Fix issues and improve onboarding.
- Launch paid Starter, Growth, Pro and Enterprise plans.
- Monitor support load, retention and unit economics.
Phase 8 --- Scale
- Optimize database and infrastructure.
- Improve multi-branch management.
- Advanced analytics and automation.
- International currency, locale, time-zone, tax and payment support.
- Split services only when justified by real scale.
20. Testing and acceptance criteria
A feature is not complete until it has: - UI implementation. - Backend
implementation. - Database persistence. - Authentication and
authorization. - Tenant isolation. - Input validation. - Error
handling. - Loading, empty and failure states. - Audit history where
relevant. - Automated tests. - Documentation for important business
rules.

Mandatory test scenarios: - Subscription activation on first, middle and
last day of month. - Leap-year and month-end expiry. - Multiple leave
requests and allowance exhaustion. - Leave after cutoff. - Business
holiday overlapping customer leave. - Zero free leave allowance. -
Absence without leave request. - Meal change before and after cutoff. -
Meal change after kitchen lock. - Meal unavailable or capacity
exceeded. - Failed delivery and replacement/credit. - Payment success,
failure, pending and duplicate webhook. - Double payment, partial
payment, advance payment and refund. - SaaS expiry, grace period,
renewal and plan change. - Policy changed while existing subscriptions
are active. - One customer belonging to multiple businesses. - Staff
attempting unauthorized access. - Cross-business ID manipulation. -
Concurrent updates by owner and customer. - Branch-specific closure. -
Notification provider outage. - Database backup and restoration.

Do not release a financial or tenant-isolation feature with only
happy-path tests.
21. Definition of MVP and release boundaries
The architecture must support the complete product vision, but MVP
implementation should focus on the minimum coherent paid product.
MVP
- Three primary roles.
- Business onboarding.
- Business and customer management.
- SaaS plans and paid subscription management.
- Policy templates and customization.
- Business feature availability.
- Food plans and subscriptions.
- Subscription validity and renewal.
- Leave requests and policy calculations.
- Meal schedule and enabled meal changes.
- Menus and business holidays.
- Billing and Digital Khata.
- Cash/UPI recording and an initial online payment integration.
- Customer portal.
- Basic notifications and reminders.
- Basic reports.
- Audit logs, backups and tenant isolation.
Later releases
- Advanced route optimization.
- Advanced inventory and procurement.
- Loyalty and referral programs.
- Advanced analytics.
- Complex multi-branch workflows.
- More integrations and international localization.
- AI-assisted forecasting or other advanced automation.
Do not remove these later-release features from the long-term product
scope. Implement them when the earlier phases are stable.
22. Agent execution protocol
Before coding: 1. Read this entire document. 2. Inspect the existing
repository and report its current structure. 3. Identify existing code,
frameworks, database and completed features. 4. Do not overwrite or
delete working code without understanding it. 5. Produce a short
implementation plan for the next phase. 6. Identify unresolved decisions
and ask only questions that block safe implementation.

While coding: 1. Work in small, testable increments. 2. Follow existing
project conventions where sound. 3. Keep modules separated by business
domain. 4. Validate on the backend even if frontend validation exists.
5. Write migrations and tests with schema changes. 6. Use environment
variables for secrets and configuration. 7. Never commit credentials or
real customer data. 8. Do not use fake success responses for payment,
notification or persistence features. 9. Document assumptions and
deviations. 10. Keep the application runnable after each milestone.

After each milestone, report: - What was implemented. - What is
working. - Files/modules changed. - Database migrations added. - Tests
executed and their results. - Known limitations. - Security or
data-integrity concerns. - Recommended next milestone.

If a requested change conflicts with this specification: - Explain the
conflict. - Explain the effect on users, data, pricing or
architecture. - Propose the smallest safe solution. - Wait for
confirmation before making a material product decision.
23. Final product principles
The following principles override convenience shortcuts:
1. One platform, many independent businesses.
2. Exactly three primary roles.
3. Staff access is permission-based and subordinate to Business Admin.
4. Every business controls its own policies.
5. Every business chooses which customer features to enable, subject to
   its SaaS plan.
6. Customers see only features available to them.
7. SaaS subscriptions and food subscriptions are separate.
8. No free entry plan; Starter begins at ₹199/month.
9. Published plan prices and limits must be transparent.
10. Existing customers must not receive silent price increases.
11. Financial history must be accurate and auditable.
12. Leave, meal, holiday and billing rules must be policy-driven.
13. Customer and business data must be securely isolated.
14. Free tools are acceptable for development, but real customer data
    requires durable production infrastructure.
15. Build for small businesses first without blocking future
    enterprise-scale operations.
Final instruction: Treat this document as the master product and
engineering specification. Build the application to satisfy it, phase by
phase. Do not reduce the product to a simple customer register or
billing app. The goal is a complete, configurable operating platform for
mess, Khanaval, tiffin, dabba and meal-service businesses.