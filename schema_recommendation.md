Schema Decision—"Adding Region"

Product wants a new card: “Top songs in your region,” with region display names and sub-regions. Region is not in the schema yet. Discuss the options as a team, then choose one and explain it in your own words, in four to six sentences.

Denormalize: add a region_code column to every row in plays.
Normalize: create a regions table (code, display name, parent region) and add a region_id column to listeners.
Hybrid: your own mix, for example a regions table plus a region_code copied onto plays.
Your reasoning must cover four things: write volume (plays gets a new row for every play), join cost when the report runs, index size, and what you learned fixing Report A. There is no single right answer; your reasoning is what is graded.

I would choose the normalized design which stores region names and parent regions in a small `regions` table, and keep a `region_id` on each listener. Since every play creates a new row, this avoids repeating region data in the `plays` table and region details will be updated in one place. The report will need to join plays to listeners and then regions, which can add read-time work, but we can index listener region and play user_id keys. Indexing region once per listener should take much less space than storing and indexing it on every play. In Report A, the index on`user_id` followed by a `played_at` helped to avoid scanning unrelated plays, so region reports should also index the columns used to filter and join.