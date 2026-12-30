-- Synthetic data for software testing. HCSM4-REPO-TEXT-MARKER-7731
-- Net settled fare per carrier and month.
-- Net settled fare is the reported fare plus the carrier-imposed surcharges YQ and YR, minus the interline service
-- charge. Only coupons with status 'F' (flown) count, because a fare is earned when the coupon is flown.
CREATE OR REPLACE VIEW FINANCE.NET_SETTLED_FARE AS
SELECT
    c.CARRIER_NAME,
    DATE_TRUNC('month', s.FLIGHT_DATE)                                        AS SETTLEMENT_MONTH,
    SUM(s.REPORTED_FARE + s.YQ_AMOUNT + s.YR_AMOUNT - s.INTERLINE_CHARGE)     AS NET_SETTLED_FARE
FROM TICKETING.SAT_COUPON s
JOIN REF.DIM_CARRIER c ON c.CARRIER_CODE = s.CARRIER_CODE
WHERE s.COUPON_STATUS = 'F'
  AND s.SUB_TICKET_CODE <> 'J'   -- a conjunction ticket repeats the fare of the primary ticket
GROUP BY 1, 2;
