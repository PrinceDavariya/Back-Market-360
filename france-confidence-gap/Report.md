# Back Market · Closing the Confidence Gap

**Independent International Business Management case**

France · 5 December 2026 · Public desktop shopping journey

## Executive decision

Pilot a configuration summary on French smartphone product pages that shows the chosen battery, its minimum capacity at delivery, and the estimated one-device total including the quality-control fee. First, verify that keyboard and pointer selections persist into the basket. The audit confirmed two configurations within €350. The item prices of €293 and €305 became basket totals of €297.99 and €310.49 respectively, with free standard delivery in both cases. The €12 upgrade at product level became €12.50 in the basket. [E06](2026-12-05-06-panier.jpg) · [E09](2026-12-05-09-panier-batterie-neuve.jpg)

## Audit design

I followed a French public desktop-browser journey in a narrow in-app viewport as a hypothetical first-time refurbished-phone buyer with an all-in €350 budget, standard delivery, no trade-in or mobile plan, and no optional add-ons. I chose an unlocked iPhone 13 to anchor the benchmark. The audited offer was blue, 128 GB, État correct, physical SIM plus eSIM. I used public search, configured the phone and inspected the basket in one browsing session. The temporary basket was emptied. The journey stopped before checkout, with no purchase, account creation or personal data entry. [Storefront](https://www.backmarket.fr/fr-fr) · [Search](https://www.backmarket.fr/fr-fr/search?q=iPhone+13) · [Exact product route](https://www.backmarket.fr/fr-fr/p/iphone-13-128-go-bleu-debloque-tout-operateur/e4d4b68e-9dec-438d-be52-d348924bfe62?l=12)

| ID | Step | Dated observation |
|---|---|---|
| [E01](2026-12-05-01-search.jpg) | Discovery | The site returned matching iPhone variants and accessories. A price filter was visible. |
| [E02](2026-12-05-02-produit.jpg) | Default offer | €293 for standard battery. Condition options, illustrative wear, free standard delivery, seller attribution and commercial protection were available on the page. A seasonal banner and product reassurance advertised returns through 31 January. |
| [E03](2026-12-05-03-batterie.jpg) | Keyboard selection | The accessibility snapshot marked the €305 new-battery radio checked after Space. The screenshot shows focus on New, the visual highlight on Standard and a €293 purchase summary. |
| [E04](2026-12-05-04-reprise.jpg) | First interruption | Adding the phone opened a trade-in prompt with a skip action. |
| [E05](2026-12-05-05-accessoires.jpg) | Second interruption | Skipping trade-in opened an accessory screen before the basket button. |
| [E06](2026-12-05-06-panier.jpg) | First basket | Standard battery carried through at €293. The fee was €4.99 and the basket total was €297.99. Repair options were visible. |
| [E07](2026-12-05-07-frais.jpg) | Fee explanation | The basket control explained the fee’s role in quality checks and linked to its schedule. |
| [E08](2026-12-05-08-batterie-clic.jpg) | Pointer replay | Clicking the visible new-battery label updated the settled purchase summary to €305 and the selected battery to new. |
| [E09](2026-12-05-09-panier-batterie-neuve.jpg) | Second basket | New battery carried through at €305, with a €5.49 fee and €310.49 total. |

Screenshot crops show the browser viewport at the recorded step. The descriptions also draw on the rendered page’s accessibility state. The keyboard result is one observed discrepancy and the pointer replay succeeded. Root cause, prevalence and timing sensitivity are open questions. The battery detail control was present, but opening it timed out during the audit. Its contents and visibility across page variants remain unverified.

## Priorities and assumptions

| Priority | What the audit shows | Hypothesis and next decision |
|---|---|---|
| P0 · Verify configuration integrity | A checked radio and the resulting basket differed on one keyboard attempt. A pointer replay successfully added the new-battery offer. E03/E06/E08/E09. | Selection state or timing may differ by input. Recheck standard browser combinations, slow/no-network behavior in an authorized test environment, Enter/Space/arrow navigation and keyboard-only assistive technology. If reproducible, fix before experimenting. |
| P1 · Test earlier price and battery clarity | Both product prices rose in the basket. The fee already had an explainer. The battery options used everyday/intensive-use labels in the observed picker, and a separate quality control for capacity was present. E02/E06/E07/E09. | Putting fee-inclusive estimates and option-specific capacity alongside the picker may improve comprehension and reduce price surprise. Test before investing across the catalogue. |
| P2 · Recheck the path to basket | Trade-in and accessories required consecutive decisions even for this phone-only task. E04/E05. | Moving one offer after a clear basket summary could reduce perceived effort. Measure attach rates and contribution in a separate experiment. |
| P3 · Monitor discovery | Search mixed handsets and accessories and exposed filtering. E01. | An accessory-free search may help some shoppers. Defer until more search tasks establish the need. |

Priority weighs likelihood of a materially wrong selection, proximity to purchase, confidence in the observation and implementation effort. P0 is a verification gate. P1 is the proposed experiment. E04/E05 establish the added steps, and their impact on shoppers remains unmeasured.

## French competitive context

| Retailer and public surface | Battery promise and presentation | Returns and commercial warranty |
|---|---|---|
| Back Market · audited offer and French help | Standard ≥85%, Premium ≥90%, selected new battery 100% at delivery per help. The observed picker displayed two paid offer choices and use labels. | Ordinary 30-day return window and 12-month commercial warranty from seller. Seasonal extension to 31 January for eligible orders. |
| Swappie · iPhone 13 128 GB Minuit | The product page places a standard ≥86% statement directly under battery choices. The retrieved configuration showed out of stock. | Public France materials advertise 14 days and 24 months. Holiday orders from 11 Nov–31 Dec 2026 have free returns until 15 Jan 2027 per FAQ. |
| CertiDeal · iPhone 13 category and FAQ | FAQ lists ≥80% for Correct, Très bon and Parfait, ≥85% for Premium and 100% for the new-battery option at delivery as described by seller policy. | Category advertises 30 days and 30 months. The battery FAQ distinguishes faults covered by warranty from capacity decline. |

Coverage and grading definitions vary, so commercial terms and the placement of information are the benchmark. This is a public-source comparison, without a matched basket, price ranking or claims verification. Back Market describes a multi-seller marketplace with ongoing seller evaluation. A platform-level summary should read from the offer and policy systems so it stays consistent across seller inventory and seasonal terms. [Back Market quality charter](https://www.backmarket.fr/fr-fr/quality) · [Marketplace and seller checks](https://help.backmarket.com/fr-fr/articles/844979-est-ce-que-back-market-est-fiable) · [Battery thresholds](https://help.backmarket.com/fr-fr/articles/844950-quelle-est-la-duree-de-vie-de-ma-batterie) · [Return policy](https://help.backmarket.com/fr-fr/articles/845013-politique-de-retours-et-remboursements) · [Fee schedule](https://help.backmarket.com/fr-fr/articles/844915) · [Swappie product](https://swappie.com/fr/iphone/iphone-13/iphone-13-128gb-minuit-2/) · [Swappie FAQ](https://help.swappie.com/fr/article/faq-avant-lachat) · [CertiDeal category](https://certideal.com/iphone-13-reconditionne-288) · [CertiDeal battery policy](https://faq.certideal.com/fr/articles/2364354-questions-sur-la-batterie-de-mon-telephone)

## Prototype and requirements

The [interactive French concept](Prototype.html) brings the configuration and cost into one decision summary. It uses the dated basket amounts to show why the price delta is €12.50. Use a server-confirmed offer identifier for selected configuration, available inventory, item price, fee estimate and threshold. During refresh show the pending state and disable add-to-basket until the confirmation matches the selected offer. If the option disappears or the estimate changes, display the difference and require a fresh selection or confirmation. Persist the battery, grade and total through the basket transition. Link to existing quality and returns disclosures. Capacity is a policy threshold at receipt. Battery runtime varies with use. Fall back to fee disclosure with an explicit unknown total where the platform cannot quote reliably. Validate French copy, fee display and protections with the relevant business and compliance owners before trial.

## Validation plan

**Moderated usability first.** Recruit eight France-based French-speaking adults who have never bought a refurbished smartphone and have a plausible €300–€350 budget. Include mobile shoppers, desktop shoppers and keyboard-only sessions. Use static control and treatment prototypes with identical inventory and terms. Balance starting variant and assign equivalent tasks to limit learning. Ask participants to pick a phone, articulate the selected battery threshold, predict the total without optional services, and find return terms. Capture first attempt, time, stated confidence on a 1–5 scale, and anonymous error codes. Suggested gate for proceeding is at least six of eight completing battery and total tasks correctly unaided on treatment, with zero configuration mismatches and no material confusion in the keyboard task. Use this as a qualitative iteration rule. Collect informed consent only during authorized future research and store minimal coded notes.

**A/B design.** After confirming selection integrity, randomize eligible French smartphone product-page visitors 50/50 by stable visitor ID at first qualifying exposure, keeping assignment across visits. Eligibility requires supported offers and reliable fee estimates. Use first-time refurbished intent as an optional research segment where data permits. An operational new-to-site indicator is a separate proxy. Control uses the current page and treatment adds the summary. The primary metric is the share of assigned eligible visitors placing any eligible smartphone order within 7 days, counting each visitor once. Track battery comprehension in a separate survey sample, add-to-basket, selection mismatch and realized contribution. Guardrails include return rate after the applicable return window, battery and fee contact rates per 1,000 orders, p95 time to confirm an offer, and optional attach contribution. Before launch agree pause thresholds such as any reproducible mismatch, >300 ms p95 regression, or >1 pp return-rate deterioration with credible evidence. Segment by device and offer type as secondary analysis. Instrument assignment, exposure, confirmed offer, basket and order using pseudonymous IDs. QA event joins, duplicate exposure, offer match and sample-ratio imbalance before analysis.

**Sizing and readout.** An illustrative 2.5% baseline and +0.20 pp minimum detectable effect imply about 99,400 visitors per arm at 80% power with a two-sided 5% two-proportion normal approximation. Use pooled 2.6% in the null variance, separate binomial variances under the alternative and round up to 100,000 per arm. If eligible traffic were 100,000 monthly, allow about two months of enrollment, then the seven-day order window and return maturation. Cover full weekly cycles, freeze the design before launch and avoid unplanned significance checks. Read the absolute lift and confidence interval alongside contribution and safeguards. Advance only if evidence supports a meaningful lift and the contribution case holds after returns. If uncertainty spans meaningful harm or the break-even point, revisit copy, targeting or economics before rollout.

## Monthly economics · hypothetical

Assumptions are 100,000 eligible visitors, 2.5% baseline conversion, €300 average order value, €18 contribution per retained order, 10% returns, €12 cost per returned order, and €2,000 monthly incremental cost. Contribution per placed order is €15 on these inputs. Placed GMV is gross value before returns. The €18 is an illustrative platform contribution input after assumed variable costs. The basket's quality-control fee does not proxy for margin.

| Case | Absolute lift | Incremental orders | Placed GMV change | Net monthly contribution |
|---|---:|---:|---:|---:|
| Downside | −0.10 pp | −100 | −€30,000 | −€3,500 |
| Base | +0.20 pp | +200 | +€60,000 | +€1,000 |
| Upside | +0.50 pp | +500 | +€150,000 | +€5,500 |

Break-even is +0.1333 pp at the model defaults. At 15% returns, contribution per placed order falls to €13.50 and the same base lift yields €700 monthly. The model assumes equal per-order economics for incremental orders and no change in economics for baseline orders. A realized trial model should measure both arms' return costs, seller mix, optional attach, support, cannibalization and implementation cost. [Editable dashboard](Dashboard.html) · [SQLite logic](analysis.sql)

## Limitations and internship framing

This is one auditor, one desktop session, one model and one holiday-period observation. Offers and policy displays change. The study has no customer sample, internal analytics, live experiment, mobile audit, realized conversion or measured impact. The report makes a decision about what to validate first in France. No cross-country generalization is supported.

For an International Business Management interview, use the case to explain local-market benchmarking, marketplace incentives, prioritized product decisions and unit economics. The defensible claim is that the project audited the French buying journey, translated the observations into a prototype, and designed ways to measure commercial and customer effects.
