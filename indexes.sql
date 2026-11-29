/* 
Equality on user_id followed by a played_at range narrows Report A to one
listener's plays for the requested year. 
*/ 
CREATE INDEX idx_plays_user_id_played_at ON plays (user_id, played_at);
