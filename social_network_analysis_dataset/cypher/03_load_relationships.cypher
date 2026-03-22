// User -> Group memberships
LOAD CSV WITH HEADERS FROM 'file:///memberships.csv' AS row
MATCH (u:User {user_id: row.user_id})
MATCH (g:Group {group_id: row.group_id})
MERGE (u)-[r:MEMBER_OF]->(g)
SET r.joined_at = row.joined_at;

// Friendships (stored in one direction to avoid duplicates)
LOAD CSV WITH HEADERS FROM 'file:///friendships.csv' AS row
MATCH (u1:User {user_id: row.user_id_1})
MATCH (u2:User {user_id: row.user_id_2})
MERGE (u1)-[r:FRIEND_OF]->(u2)
SET r.since = row.since;

// User interests
LOAD CSV WITH HEADERS FROM 'file:///interests.csv' AS row
MATCH (u:User {user_id: row.user_id})
MATCH (t:Topic {topic_id: row.topic_id})
MERGE (u)-[r:INTERESTED_IN]->(t)
SET r.level = row.level;

// User posted Post
LOAD CSV WITH HEADERS FROM 'file:///posts.csv' AS row
MATCH (u:User {user_id: row.author_id})
MATCH (p:Post {post_id: row.post_id})
MERGE (u)-[:POSTED]->(p);

// Post in Group
LOAD CSV WITH HEADERS FROM 'file:///posts.csv' AS row
MATCH (p:Post {post_id: row.post_id})
MATCH (g:Group {group_id: row.group_id})
MERGE (p)-[:IN_GROUP]->(g);

// Post tagged with Topic
LOAD CSV WITH HEADERS FROM 'file:///post_topics.csv' AS row
MATCH (p:Post {post_id: row.post_id})
MATCH (t:Topic {topic_id: row.topic_id})
MERGE (p)-[:TAGGED_WITH]->(t);

// User reacted to Post
LOAD CSV WITH HEADERS FROM 'file:///reactions.csv' AS row
MATCH (u:User {user_id: row.user_id})
MATCH (p:Post {post_id: row.post_id})
MERGE (u)-[r:REACTED_TO]->(p)
SET r.type = row.reaction_type,
    r.created_at = row.created_at;

// User shared Post
LOAD CSV WITH HEADERS FROM 'file:///shares.csv' AS row
MATCH (u:User {user_id: row.user_id})
MATCH (p:Post {post_id: row.post_id})
MERGE (u)-[r:SHARED]->(p)
SET r.shared_at = row.shared_at,
    r.target_type = row.target_type,
    r.target_group_id = row.target_group_id;

// User commented and comment on post
LOAD CSV WITH HEADERS FROM 'file:///comments.csv' AS row
MATCH (u:User {user_id: row.user_id})
MATCH (c:Comment {comment_id: row.comment_id})
MATCH (p:Post {post_id: row.post_id})
MERGE (u)-[:COMMENTED]->(c)
MERGE (c)-[:ON_POST]->(p);
