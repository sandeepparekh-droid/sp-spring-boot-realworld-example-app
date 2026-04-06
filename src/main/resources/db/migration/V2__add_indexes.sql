-- Indexes for articles table
CREATE INDEX idx_articles_user_id ON articles(user_id);
CREATE INDEX idx_articles_created_at ON articles(created_at);

-- Indexes for article_tags table
CREATE INDEX idx_article_tags_article_id ON article_tags(article_id);
CREATE INDEX idx_article_tags_tag_id ON article_tags(tag_id);

-- Indexes for article_favorites table
CREATE INDEX idx_article_favorites_article_id ON article_favorites(article_id);
CREATE INDEX idx_article_favorites_user_id ON article_favorites(user_id);

-- Indexes for comments table
CREATE INDEX idx_comments_article_id ON comments(article_id);
CREATE INDEX idx_comments_user_id ON comments(user_id);

-- Indexes for follows table
CREATE INDEX idx_follows_user_id ON follows(user_id);
CREATE INDEX idx_follows_follow_id ON follows(follow_id);
CREATE UNIQUE INDEX idx_follows_unique ON follows(user_id, follow_id);
