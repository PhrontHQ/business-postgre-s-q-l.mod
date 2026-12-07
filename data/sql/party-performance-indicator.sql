-- PartyPerformanceIndicator: a party lists an indicator at most once.
ALTER TABLE "PartyPerformanceIndicator"
  ADD CONSTRAINT "one_listing_per_party_and_indicator" UNIQUE ("party", "performanceIndicator");

-- "performanceTarget" is embedded like other quantities:
--   "performanceTargetValue", "performanceTargetUnit", "performanceTargetType", "performanceTargetCanonical".
