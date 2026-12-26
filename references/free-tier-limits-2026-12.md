# Free tiers to check before you launch: push, maps, login

- **Checked:** 26 December 2026, against each provider's own pricing page and docs
- **Prices quoted are:** vendor list prices in USD, monthly billing, no tax
- **Applies to:** any app that needs push notifications, maps on a website, or a login system
- **Read this before:** picking a provider. The numbers below are the ceilings, not the costs.

Free tiers are marketing until you know where they stop. This note records where each of the six
providers actually stops, what happens when you cross the line, and the parts the headline
comparison leaves out.

---

## 1. Push notifications

| Provider | Free ceiling | First paid step | What happens at the ceiling |
|---|---|---|---|
| OneSignal | 1,000 mobile MAU | Growth $19/mo + $0.012 per MAU | 24 hours to upgrade, then mobile push and in-app pause |
| Firebase Cloud Messaging | No user limit, no charge | — | Rate limits only: 600,000 messages/min per project |

**OneSignal.** Free covers mobile push and in-app messaging for up to 1,000 monthly active users;
email (10,000 sends/mo) and web push keep working above that. Growth is a $19 monthly base plus
$0.012 per MAU, so 1,001 MAU is $31.01. The 1,000 MAU limit took effect on 1 September 2026 for
new accounts and 1 October 2026 for existing ones.

Two traps:

- **MAU counts mobile subscriptions active in the last 30 days whether or not they opted in.**
  "1,000 users" means 1,000 active app users, not 1,000 subscribers.
- **The limit is measured over a trailing 30-day window.** Deleting subscribers does not drop you
  under the cap until that activity ages out, so you can be locked out of push for up to a month.

**FCM.** Free on both Spark and Blaze, with no monthly message cap. "Delivery only" is accurate:
you build segments, targeting and the scheduling yourself. The limits are rate, not money —
600,000 messages/min per project by default, 500 devices per multicast call, 4 KB payload.
Watch the neighbours: sending from Cloud Functions needs the Blaze plan, and you still have to
store device tokens somewhere.

**Choose on:** whether you want to build the dashboard, journeys and segments yourself (FCM) or
pay for them (OneSignal). Below 1,000 active users, OneSignal costs nothing and saves the build.

---

## 2. Maps on a website

| Provider | Free ceiling | First paid step | Limits |
|---|---|---|---|
| Google Maps (Dynamic Maps) | 10,000 loads/mo (global) · **70,000 (India pricing)** | $7 per 1,000 to 100k, then $5.60 → $4.20 → $2.10 → $0.53 | Per-SKU caps; volume tiers across the billing account |
| OpenFreeMap | No view or request limit | Donation-funded | No search, no routing, no SLA |

**Google.** Dynamic Maps gives 10,000 free loads a month on the global list, then $7 per 1,000 up
to 100,000, then volume tiers. Each SKU has its own monthly cap (Geocoding, Places and Routes are
separate caps), and Maps Embed and the Maps SDK are unlimited free.

**Check which price list applies to you.** Accounts billed at India pricing get **70,000 free
requests per Essentials SKU per month** — seven times the global cap. For an India-based app with
Indian traffic, Google may be the cheap option rather than the expensive one.

**OpenFreeMap** is genuinely unlimited and genuinely free: no API key, no registration, no
cookies, commercial use allowed. It is also a one-person project funded by donations, with no
SLA on the public instance.

**The saving is not free — it moves.** OpenFreeMap gives you tiles and nothing else: no geocoding
(search), no routing (directions), no static images, no satellite. A store locator or directory
still needs an address search and a route, so you pair it with Nominatim/Photon and OSRM/Valhalla
— or you buy those from Google. Budget the pairing, not the swap.

---

## 3. Login

| Provider | Free ceiling | First paid step | Notes |
|---|---|---|---|
| Auth0 | 25,000 MAU | B2C Essentials $35/mo at 500 MAU, $0.07/MAU → $2,100 at 30,000 | Free plan includes 1 custom domain (card verification) |
| WorkOS | 1,000,000 MAU | $2,500 per additional million | Custom domain $99/mo; SSO/SCIM $125 per connection/mo |

**Auth0.** Free up to 25,000 MAU with passwordless, passkeys, unlimited social connections and
five organisations. Above 25,000 you must move to a paid plan; the public slider's last stop is
30,000+ at $2,100/mo (B2C Essentials). B2B plans are priced separately and start higher.

**WorkOS.** AuthKit is free to 1 million monthly active users, then $2,500 per additional million.
A custom domain is $99/mo — but since 20 November 2026 a subdomain of `authkit.app` is free, and
Auth0's free plan already includes one custom domain. So the domain is not the differentiator it
looks like.

**Where a WorkOS bill actually comes from:** enterprise connections, $125/mo each for SSO and
SCIM. A B2B customer needing both costs $250/mo — that, not user count, is the number to model.

**Choose on:** the 25,000 break point. Below it both are free; above it Auth0 starts charging and
WorkOS does not until a million. If you expect to stay small, pick whichever you would rather
migrate off later.

---

## The checklist for the next app

1. **Push** — how many *active* users in 30 days, not subscribers? Under 1,000: OneSignal free.
   Above, or unpredictable: FCM, and budget the targeting layer.
2. **Maps** — is the traffic Indian? Check the India price list before comparing Google to
   OpenFreeMap. If you need search or directions, price those too — they are not free anywhere.
3. **Login** — will you pass 25,000 monthly active users? If no, both are free. If yes, the bill
   starts at Auth0 and the WorkOS cost is per enterprise connection, not per user.
4. **Re-check the page on the day you sign up.** All three vendors changed terms in 2026:
   OneSignal's MAU cap (September), WorkOS's free subdomain (November), Google's free caps
   replacing the $200 monthly credit (March 2025).

## Sources

- OneSignal pricing and billing FAQ — onesignal.com/pricing, documentation.onesignal.com/docs/en/billing-faq
- Firebase pricing plans — firebase.google.com/docs/projects/billing/firebase-pricing-plans
- Google Maps Platform price list and pricing categories — developers.google.com/maps/billing-and-pricing
- OpenFreeMap — openfreemap.org and github.com/hyperknot/openfreemap
- Auth0 pricing and FAQ — auth0.com/pricing, auth0.com/faq
- WorkOS pricing — workos.com/pricing

## Unverified

- Third-party price trackers were used only to confirm the vendor pages; where they disagreed the
  vendor page won.
- Volume-tier prices above the first paid step were read from the list, not modelled for a real
  bill.
- Currency, tax and regional eligibility (including Google's India pricing) depend on the billing
  account and were not tested.
