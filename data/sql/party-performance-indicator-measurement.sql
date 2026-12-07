-- PartyPerformanceIndicatorMeasurement: storage notes (proposal 6, § 3.4 and § 3.8)

-- At most one measurement per indicator, subject and measured time range.
-- Exact equality, not an exclusion constraint on overlap: rolling 12-month
-- measurements overlap each other by design.
ALTER TABLE "PartyPerformanceIndicatorMeasurement"
  ADD CONSTRAINT "one_measurement_per_indicator_subject_time_range"
  UNIQUE ("performanceIndicator", "subject", "measuredTimeRange");

-- Quantities are embedded in the owner's row (proposal 5, § Quantity algebra, Storage):
--   "<property>Value"     numeric  magnitude, in the unit it was entered in
--   "<property>Unit"      uuid     the Unit
--   "<property>Type"      uuid     quantity type; usually inherited from the indicator, then not stored
--   "<property>Canonical" numeric  magnitude in the canonical unit, computed by the worker in SQL
-- for "calculatedPerformance", "providedPerformance" and "performanceTarget".
--
-- "variableValues" is one jsonb column:
--   {"lostTimeCases": {"value": "2", "unit": "<uuid>"}, "hoursWorked": {"value": "400000", "unit": "<uuid>"}}
-- Values are strings so decimals stay exact. A converter maps it to Quantity objects.
--
-- "isSuccessCriteriaMet" and "isWarningCriteriaMet" are stored (boolean, NULL = unknown),
-- so "every KPI under this Plant CC that misses its target" is one query.

CREATE INDEX ON "PartyPerformanceIndicatorMeasurement" ("subject", "measuredTimeRange");
CREATE INDEX ON "PartyPerformanceIndicatorMeasurement" ("performanceIndicator", "isSuccessCriteriaMet");
