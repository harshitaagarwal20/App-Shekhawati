-- ===========================================================================
--  A roll number is unique within ONE RECEIPT, not across all stock.
--
--  Roll numbers are the mill's labels, and mills restart them: the store
--  receives a roll "250" for one buyer and, a month later, another roll "250"
--  for a different buyer. The global index refused the second one, and the
--  storeman had no way to enter the roll under the number printed on it.
--
--  What still has to be refused is the same number twice on one GRN - that
--  is a typing slip, not two rolls. This index enforces it per GRN line; the
--  application also checks across the lines of a multi-line receipt, which an
--  index on fabric_rolls cannot see (see assertRollNoAvailable).
--
--  Rolls with no GRN (opening balances) are left out, as are written-off rolls
--  - the F-04 rule, unchanged: a reversed receipt gives its roll numbers back.
-- ===========================================================================

DROP INDEX IF EXISTS "fabric_rolls_live_roll_no";

CREATE UNIQUE INDEX IF NOT EXISTS "fabric_rolls_live_roll_no_per_grn"
  ON "fabric_rolls"("grn_id", "roll_no")
  WHERE "written_off_at" IS NULL AND "grn_id" IS NOT NULL;
