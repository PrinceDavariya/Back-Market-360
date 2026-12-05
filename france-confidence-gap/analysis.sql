CREATE VIEW basket_audit AS
SELECT id, battery, item_eur, fee_eur, shipping_eur, total_eur,
       ROUND(350 - total_eur, 2) AS budget_remaining_eur,
       ROUND(total_eur - item_eur - fee_eur - shipping_eur, 2) AS reconciliation_eur
FROM evidence WHERE stage = 'Basket';

CREATE VIEW scenario_model AS
WITH assumptions(label, conversion_change) AS (
  VALUES ('Downside', -0.001), ('Base', 0.002), ('Upside', 0.005)
), inputs AS (
  SELECT 100000 AS visitors, 0.025 AS baseline, 300 AS basket_value,
         18 AS retained_contribution, 0.10 AS return_rate, 12 AS return_cost,
         2000 AS monthly_cost
), modeled AS (
  SELECT *, visitors * conversion_change AS incremental_orders,
         (1 - return_rate) * retained_contribution - return_rate * return_cost AS contribution_per_order
  FROM assumptions CROSS JOIN inputs
)
SELECT label, ROUND(100 * (baseline + conversion_change), 2) AS treatment_conversion_pct,
       ROUND(incremental_orders, 0) AS incremental_orders,
       ROUND(incremental_orders * basket_value, 2) AS placed_gmv_change_eur,
       ROUND(incremental_orders * contribution_per_order - monthly_cost, 2) AS monthly_net_eur,
       ROUND(100 * monthly_cost / (visitors * contribution_per_order), 4) AS break_even_lift_pp
FROM modeled;
