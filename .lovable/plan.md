# Goal

Build the uploaded master specification into a phased iPhone and Android app for meal-service businesses. The first mobile release serves both Business Admins and Customers. Keep the product configurable and multi-tenant; do not try to deliver every module in one unstructured pass.

# Verified project starting point

The project currently contains only `.gitignore`; there is no app or backend yet. The project can add an Expo phone app. Its mobile-app guidance requires a companion backend web app before enabling Lovable Cloud for shared mobile data.

# Plan

## 1. Establish the shared app foundation

- Preserve the uploaded master specification inside the project as the ongoing product reference.
- Scaffold a TanStack Start backend web app, without adding an unrelated public website, then enable Lovable Cloud and scaffold the Expo app in the supported order.
- Set up email-based sign-in, session handling, account recovery, and a profile with the user's name and photo.
- Keep role assignments separate from editable profile text. Model the three primary roles from the specification (Super Admin, Business Admin, Customer); staff remain restricted permission profiles under a Business Admin.
- Establish business memberships and tenant-scoped records from the start. Enforce business access in server operations and database policies, not just by hiding screens. Support a customer account belonging to multiple businesses.
- Build the Expo navigation and sign-in/onboarding entry points for both Business Admin and Customer. Route people only to the businesses and actions they are authorized to use.

## 2. Add configurable business setup

- Business profile, category, branch, operating model, and resumable onboarding.
- Starter templates for fixed meals, flexible meals, and meal credits, with configurable policy versions and effective dates.
- Feature catalogue and plan entitlements separate from business settings and customer permissions.
- Paid SaaS plans only; keep SaaS billing separate from customer meal subscriptions. Treat the listed ₹199 Starter price as the proposed launch price, not a guaranteed public offer.

## 3. Deliver the core owner and customer workflows

- Owner tools for customers, food plans/subscriptions, menus, holidays, daily meal counts, leave review, eligible meal changes, and subscription status.
- Customer tools for business memberships, active plans, menus and upcoming meals, policy-allowed leave and meal changes, bills, balances, receipts, and payment history.
- Validate cutoffs, capacity, membership, feature entitlement, and current policy on the server. Keep immutable policy versions and record accepted terms.

## 4. Add auditable finance and payments

- Invoice snapshots, Digital Khata, append-only ledger entries, cash/UPI records, partial payments, receipts, credits, and traceable refunds.
- Keep food-subscription billing separate from SaaS subscription billing.
- Add the initial online payment provider behind an adapter, with verified callbacks and idempotent payment handling; live processing waits for real provider setup and credentials.

## 5. Prepare the MVP for pilot use

- Basic reminders/notifications, reports, audit history, exports, backups, and clear loading, empty, retry, and failure states.
- Verify tenant isolation, policy edge cases, duplicate/retried operations, and role permissions with automated tests before describing financial or access-control features as complete.
- Keep later-release features such as advanced inventory, route optimization, loyalty, and advanced analytics in the roadmap rather than faking them in the first release.

# Technical details

- Platform-supported approach: Expo for iOS/Android, a TanStack Start companion backend with Lovable Cloud for shared PostgreSQL-backed data. This differs from the specification's recommended FastAPI/SQLAlchemy option, while retaining one modular backend and shared domain rules. Lovable Cloud is the supported path here for persistent app data and authentication.
- The backend web app is scaffolded before Cloud is enabled; the Expo app then uses the generated backend integration and declared server operations for data access.
- Use secure user-role assignments and business memberships. Each business-owned record carries `business_id`; use `branch_id` where appropriate. Avoid client-supplied tenant identifiers as authorization proof.
- Keep the data model ready for all three primary roles, while the initial phone screens focus on Business Admin and Customer. Super Admin platform operations can be delivered in a later platform-admin surface.
- No payment, notification, persistence, or authorization flow should report success before its real operation succeeds.

# Acceptance checks

- A person can sign in, retain a profile name/photo, and reach the correct Business Admin or Customer experience.
- A customer can switch only among their actual business memberships.
- Requests that substitute another business's identifier are rejected, including when a user is otherwise signed in.
- Roles and staff permissions are not self-granted from profile edits.
- Profile access is owner-limited; sensitive actions and financial adjustments retain an audit trail.
- The required tests and the platform build check pass for each milestone before moving on.

# Deferred inputs

Live payments require the user's payment-provider account and credentials. Other service integrations (WhatsApp, SMS, email, push) should be wired only when configured; until then the app must show their real unavailable state rather than a fake delivery success.
