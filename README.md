# Chai Corner: Coupon Analysis with SQL (PostgreSQL)

A small case study on a cafe chain's WEEKEND20 coupon (Nov 2025).
Tools: PostgreSQL, pgAdmin.

## Questions answered
1. Which outlet earned more in November? -> Indiranagar (Rs 1,700 vs Rs 1,260)
2. How many orders used the coupon and what did it cost? -> 5 orders, Rs 390
3. Which coupon orders broke the weekend-only rule? -> Order 8 (a Wednesday, Rs 100)
4. Do coupon orders look bigger? -> Rs 390 vs Rs 280 average, but the sample is small
5. A 5-metric weekly coupon report for the owner

# Screenshots
<img width="1106" height="705" alt="Orders" src="https://github.com/user-attachments/assets/1cdf8c3e-3988-4533-99b6-a46cefa3728d" />
<img width="876" height="422" alt="Coupons" src="https://github.com/user-attachments/assets/abc07284-2624-4afd-8b05-fddc9ddd7e56" />


## SQL concepts used
GROUP BY, aggregate functions (COUNT, SUM, AVG), WHERE filters,
EXTRACT(DOW FROM date), CASE WHEN, ROUND

## Key learning
Comparing weekend coupon orders with all non-coupon orders is not a fair
comparison. Weekend-only, the gap shrinks (Rs 362.50 vs Rs 300).

## Files
See queries.sql for all queries and the PDF for full answers.
