// Users
LOAD CSV WITH HEADERS FROM 'file:///users.csv' AS row
MERGE (u:User {user_id: row.user_id})
SET u.name = row.name,
    u.age = toInteger(row.age),
    u.city = row.city,
    u.country = row.country,
    u.main_interest = row.main_interest;

// Groups
LOAD CSV WITH HEADERS FROM 'file:///groups.csv' AS row
MERGE (g:Group {group_id: row.group_id})
SET g.name = row.name,
    g.description = row.description,
    g.category = row.category;

// Topics
LOAD CSV WITH HEADERS FROM 'file:///topics.csv' AS row
MERGE (t:Topic {topic_id: row.topic_id})
SET t.name = row.name,
    t.description = row.description;

// Posts
LOAD CSV WITH HEADERS FROM 'file:///posts.csv' AS row
MERGE (p:Post {post_id: row.post_id})
SET p.content = row.content,
    p.created_at = row.created_at,
    p.visibility = row.visibility;

// Comments
LOAD CSV WITH HEADERS FROM 'file:///comments.csv' AS row
MERGE (c:Comment {comment_id: row.comment_id})
SET c.content = row.content,
    c.created_at = row.created_at;
