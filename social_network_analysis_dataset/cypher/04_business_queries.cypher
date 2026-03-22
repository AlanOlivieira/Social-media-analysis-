// 1) Users with most friendships
MATCH (u:User)-[:FRIEND_OF]-(:User)
RETURN u.name AS user, count(*) AS connections
ORDER BY connections DESC;

// 2) Posts with highest engagement (reactions + comments + shares)
MATCH (p:Post)
OPTIONAL MATCH (:User)-[r:REACTED_TO]->(p)
WITH p, count(r) AS reactions
OPTIONAL MATCH (:Comment)-[:ON_POST]->(p)
WITH p, reactions, count(*) AS comments
OPTIONAL MATCH (:User)-[s:SHARED]->(p)
RETURN p.post_id AS post_id, p.content AS content,
       reactions, comments, count(s) AS shares,
       reactions + comments + count(s) AS total_engagement
ORDER BY total_engagement DESC;

// 3) Most popular groups by number of members
MATCH (:User)-[:MEMBER_OF]->(g:Group)
RETURN g.name AS group, count(*) AS members
ORDER BY members DESC;

// 4) Topics with most interested users
MATCH (:User)-[:INTERESTED_IN]->(t:Topic)
RETURN t.name AS topic, count(*) AS interested_users
ORDER BY interested_users DESC;

// 5) Users with similar interests
MATCH (u1:User)-[:INTERESTED_IN]->(t:Topic)<-[:INTERESTED_IN]-(u2:User)
WHERE id(u1) < id(u2)
RETURN u1.name AS user1, u2.name AS user2, count(t) AS shared_topics
ORDER BY shared_topics DESC;

// 6) Groups generating more engagement
MATCH (p:Post)-[:IN_GROUP]->(g:Group)
OPTIONAL MATCH (:User)-[r:REACTED_TO]->(p)
WITH g, p, count(r) AS reactions
OPTIONAL MATCH (:Comment)-[:ON_POST]->(p)
WITH g, p, reactions, count(*) AS comments
RETURN g.name AS group, sum(reactions + comments) AS engagement
ORDER BY engagement DESC;
