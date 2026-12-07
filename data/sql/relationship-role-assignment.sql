-- RelationshipRoleAssignment: constraints and indexes (proposal 5, § Validation, § Queries and indexes)
-- Requires btree_gist for the exclusion constraints.
CREATE EXTENSION IF NOT EXISTS btree_gist;

-- V3, for roles whose maximum is 1 (e.g. Pillar Owner, Customer).
-- "isSingleHolder" is set from the role's maximum (looked up along its type chain) when the assignment is written.
-- "party" must be part of the constraint: one Owner role, defined on the Pillar prototype,
-- is shared by every pillar.
ALTER TABLE "RelationshipRoleAssignment" ADD CONSTRAINT "single_holder"
  EXCLUDE USING gist ("party" WITH =, "relationshipRole" WITH =, "existenceTimeRange" WITH &&)
  WHERE ("isSingleHolder");

-- V7: rankings are unique among overlapping assignments of the same role with the same party.
ALTER TABLE "RelationshipRoleAssignment" ADD CONSTRAINT "unique_ranking"
  EXCLUDE USING gist ("party" WITH =, "relationshipRole" WITH =, "ranking" WITH =, "existenceTimeRange" WITH &&)
  WHERE ("ranking" IS NOT NULL);

-- P.heldRoles, "my suppliers"
CREATE INDEX ON "RelationshipRoleAssignment" ("assignee", "relationshipRole") INCLUDE ("party");
-- X.roleHolders
CREATE INDEX ON "RelationshipRoleAssignment" ("party", "relationshipRole") INCLUDE ("assignee");

-- V3 for maximums above 1 has no declarative form: checked by the worker on write,
-- counting overlapping assignments of the same (party, relationshipRole).
