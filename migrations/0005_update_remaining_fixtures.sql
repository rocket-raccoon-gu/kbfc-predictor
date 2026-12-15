-- Replace outdated remaining fixtures with the latest ISL schedule.
-- Kickoffs are stored in UTC. 2:30 pm Qatar = 11:30Z, 5:00 pm Qatar = 14:00Z.
-- Odisha Dec 20 is removed (moved to a later home fixture); clear its picks first.

DELETE FROM predictions WHERE match_id IN ('ofc-dec20', 'bfc-jan03', 'mbsg-jan10');
DELETE FROM matches WHERE id IN ('ofc-dec20', 'bfc-jan03', 'mbsg-jan10');

-- Keep East Bengal (home) on 16 Jan; ensure details stay correct.
UPDATE matches
SET opponent = 'East Bengal FC',
    short_name = 'East Bengal',
    venue = 'JLN Stadium, Kochi',
    is_home = 1,
    kickoff = '2027-01-16T14:00:00.000Z'
WHERE id = 'ebfc-jan16';

INSERT OR IGNORE INTO matches (id, opponent, short_name, venue, is_home, kickoff, kbfc_score, opponent_score) VALUES
  ('mbsg-jan23', 'Mohun Bagan Super Giant', 'Mohun Bagan', 'JLN Stadium, Kochi', 1, '2027-01-23T14:00:00.000Z', NULL, NULL),
  ('ik-feb07', 'Inter Kashi', 'Inter Kashi', 'JLN Stadium, Kochi', 1, '2027-02-07T11:30:00.000Z', NULL, NULL),
  ('ofc-feb14', 'Odisha FC', 'Odisha', 'JLN Stadium, Kochi', 1, '2027-02-14T11:30:00.000Z', NULL, NULL),
  ('cfc-feb28', 'Chennaiyin FC', 'Chennaiyin', 'JLN Stadium, Kochi', 1, '2027-02-28T11:30:00.000Z', NULL, NULL),
  ('pfc-mar03', 'Punjab FC', 'Punjab', 'Jawaharlal Nehru Stadium, Delhi', 0, '2027-03-03T14:00:00.000Z', NULL, NULL),
  ('ebfc-mar07', 'East Bengal FC', 'East Bengal', 'Vivekananda Yuba Bharati Krirangan, Kolkata', 0, '2027-03-07T14:00:00.000Z', NULL, NULL),
  ('mcfc-mar13', 'Mumbai City', 'Mumbai City', 'Mumbai Football Arena, Mumbai', 0, '2027-03-13T14:00:00.000Z', NULL, NULL),
  ('bfc-mar18', 'Bengaluru FC', 'Bengaluru', 'JLN Stadium, Kochi', 1, '2027-03-18T14:00:00.000Z', NULL, NULL),
  ('fcg-apr03', 'FC Goa', 'FC Goa', 'JLN Stadium, Kochi', 1, '2027-04-03T14:00:00.000Z', NULL, NULL);
