-- Synthetic data for software testing.
-- A partner carrier is an active carrier that shares revenue with us under an interline agreement.
-- Carriers whose agreement ended are kept for history, but they do not count as partners.
SELECT
    CARRIER_CODE,
    CASE
        WHEN AGREEMENT_END_DATE < CURRENT_DATE() THEN 'FORMER'
        WHEN INTERLINE_SHARE > 0 THEN 'PARTNER'
        ELSE 'OTHER'
    END AS CARRIER_GROUP
FROM REF.DIM_CARRIER;
