-- Synthetic analytics for Digital Banking KYC portfolio case study
-- All data is illustrative. No real customer information.

-- 1) Funnel conversion
SELECT
  stage,
  COUNT(*) AS applications,
  ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS pct_of_total
FROM (
  SELECT CASE
    WHEN status = 'Abandoned' THEN 'Abandoned'
    WHEN status = 'Activated' THEN 'Activated'
    WHEN status = 'In review' THEN 'In review'
    ELSE status
  END AS stage
  FROM applications
) s
GROUP BY stage
ORDER BY applications DESC;

-- 2) Mean decision days by risk band
SELECT
  risk_band,
  ROUND(AVG(decision_days), 2) AS mean_decision_days,
  COUNT(*) AS n
FROM applications
WHERE status IN ('Activated', 'Rejected')
GROUP BY risk_band
ORDER BY mean_decision_days DESC;

-- 3) Exception drivers
SELECT
  exception_reason,
  COUNT(*) AS cases
FROM applications
WHERE exception_flag = 1
GROUP BY exception_reason
ORDER BY cases DESC;

-- 4) Audit completeness
SELECT
  ROUND(100.0 * AVG(audit_events_present * 1.0 / audit_events_required), 1)
    AS audit_coverage_pct
FROM applications
WHERE status IN ('Activated', 'Rejected');
