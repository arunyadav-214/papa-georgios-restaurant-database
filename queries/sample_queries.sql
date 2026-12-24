-- Sample queries for the Papa Georgios Restaurant Database.
-- Load Papa_Georgios_Restaurant_final.sql first, then run this file.

USE pg_restaurant2026;

-- 1. Revenue by menu item (before discounts)
SELECT mi.item_name,
       SUM(oi.quantity)                          AS units_sold,
       SUM(oi.quantity * oi.unit_price_at_order) AS gross_sales
FROM order_items oi
JOIN menu_item_sizes ms ON ms.menu_item_size_id = oi.menu_item_size_id
JOIN menu_items mi      ON mi.menu_item_id = ms.menu_item_id
GROUP BY mi.menu_item_id, mi.item_name
ORDER BY gross_sales DESC;

-- 2. Items below their reorder threshold, and who supplies them
SELECT ii.item_name, ii.current_quantity, ii.reorder_threshold,
       ii.unit_of_measure, v.vendor_name, vi.unit_cost
FROM inventory_items ii
JOIN vendor_inventory_items vi ON vi.inventory_item_id = ii.inventory_item_id
JOIN vendors v                 ON v.vendor_id = vi.vendor_id
WHERE ii.current_quantity < ii.reorder_threshold;

-- 3. Hours worked and wages owed for hourly staff
SELECT CONCAT(e.first_name, ' ', e.last_name) AS employee, r.role_name,
       ROUND(SUM(TIMESTAMPDIFF(MINUTE, t.clock_in, t.clock_out)) / 60, 2) AS hours_worked,
       ROUND(SUM(TIMESTAMPDIFF(MINUTE, t.clock_in, t.clock_out) / 60 * p.pay_rate), 2) AS gross_pay
FROM time_clock_entries t
JOIN employees e             ON e.employee_id = t.employee_id
JOIN employee_job_history jh ON jh.employee_id = e.employee_id AND jh.end_date IS NULL
JOIN job_roles r             ON r.role_id = jh.role_id AND r.pay_type = 'Hourly'
JOIN employee_pay_history p  ON p.employee_id = e.employee_id
     AND DATE(t.clock_in) >= p.effective_from
     AND (p.effective_to IS NULL OR DATE(t.clock_in) <= p.effective_to)
WHERE t.clock_out IS NOT NULL
GROUP BY e.employee_id, employee, r.role_name
ORDER BY gross_pay DESC;

-- 4. Loyalty points balance per customer
SELECT CONCAT(c.first_name, ' ', c.last_name) AS customer,
       COALESCE(SUM(lt.points_change), 0)     AS points_balance
FROM loyalty_accounts la
JOIN customers c                  ON c.customer_id = la.customer_id
LEFT JOIN loyalty_transactions lt ON lt.loyalty_account_id = la.loyalty_account_id
GROUP BY la.loyalty_account_id, customer
ORDER BY points_balance DESC;

-- 5. Minutes from order placed to completed
SELECT o.order_id, o.order_type,
       TIMESTAMPDIFF(MINUTE,
         MIN(CASE WHEN s.status_code = 'PLACED'    THEN h.updated_at END),
         MAX(CASE WHEN s.status_code = 'COMPLETED' THEN h.updated_at END)) AS minutes_to_complete
FROM orders o
JOIN order_status_history h ON h.order_id = o.order_id
JOIN order_statuses s       ON s.status_id = h.status_id
GROUP BY o.order_id, o.order_type
ORDER BY o.order_id;
