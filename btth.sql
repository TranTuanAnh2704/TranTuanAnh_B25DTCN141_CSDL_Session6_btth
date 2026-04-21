CREATE TABLE ss6_btvn_btth;

USE ss6_btvn_btth;

-- câu 1:
SELECT posts.title, post_categories.category_name
FROM posts
JOIN post_categories ON posts.cat_id = post_categories.category_id;

-- câu 2:
SELECT posts.title, post_categories.category_name
FROM posts
LEFT JOIN post_categories ON posts.cat_id = post_categories.category_id;

-- câu 3:
SELECT post_categories.category_name, posts.title
FROM post_categories
LEFT JOIN posts ON post_categories.category_id = posts.cat_id;

-- câu 4:
SELECT title, content
FROM posts
WHERE cat_id IS NULL;

-- câu 5:
SELECT post_categories.category_name
FROM post_categories
LEFT JOIN posts ON post_categories.category_id = posts.cat_id
WHERE posts.post_id IS NULL;

-- câu 6:
SELECT post_categories.category_name, COUNT(posts.post_id) AS total_posts
FROM post_categories
LEFT JOIN posts ON post_categories.category_id = posts.cat_id
GROUP BY post_categories.category_name;

-- câu 7:
SELECT posts.title, post_categories.category_name
FROM posts
JOIN post_categories ON posts.cat_id = post_categories.category_id
WHERE post_categories.category_name LIKE '%Công nghệ%';

-- câu 8:
SELECT post_categories.category_name, posts.title
FROM post_categories
LEFT JOIN posts ON post_categories.category_id = posts.cat_id
UNION
SELECT post_categories.category_name, posts.title
FROM post_categories
RIGHT JOIN posts ON post_categories.category_id = posts.cat_id;

-- câu 9:
SELECT post_categories.category_name, COUNT(posts.post_id) AS total_posts
FROM post_categories
JOIN posts ON post_categories.category_id = posts.cat_id
GROUP BY post_categories.category_name
ORDER BY total_posts DESC
LIMIT 1;

-- câu 10:
SELECT posts.title, post_categories.category_name
FROM posts
JOIN post_categories ON posts.cat_id = post_categories.category_id
ORDER BY post_categories.category_name ASC, posts.post_id DESC;