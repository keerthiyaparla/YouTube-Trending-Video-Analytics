DROP TABLE youtube_staging
CREATE TABLE youtube_staging (
    video_id NVARCHAR(MAX),
    title NVARCHAR(MAX),
    publishedAt NVARCHAR(MAX),
    channelId NVARCHAR(MAX),
    channelTitle NVARCHAR(MAX),
    categoryId NVARCHAR(MAX),
    trending_date NVARCHAR(MAX),
    views NVARCHAR(MAX),
    likes NVARCHAR(MAX),
    dislikes NVARCHAR(MAX),
    comment_count NVARCHAR(MAX),
    thumbnail_link NVARCHAR(MAX),
    comments_disabled NVARCHAR(MAX),
    ratings_disabled NVARCHAR(MAX),
    description NVARCHAR(MAX)
);
BULK INSERT youtube_staging
FROM "C:\Users\pc\Downloads\cleaned_youtube_data.csv"
WITH (
    FIRSTROW = 2,               -- Skip header
    FIELDTERMINATOR = ',',      -- CSV columns are comma-separated
    ROWTERMINATOR = '\n',       -- End of line
    CODEPAGE = '65001',         -- Handle UTF-8
    TABLOCK
);
SELECT TOP 10 * FROM youtube_staging;



SELECT COUNT(*) AS total_rows FROM youtube_staging;
SELECT TOP 5 * FROM youtube_staging;
WITH cte AS (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY video_id, trending_date ORDER BY video_id) AS rn
    FROM youtube_staging
)
DELETE FROM cte WHERE rn > 1;
SELECT TOP 10 channelTitle, COUNT(*) AS total_trending_videos
FROM youtube_staging
GROUP BY channelTitle
ORDER BY total_trending_videos DESC;


SELECT categoryId, COUNT(*) AS total_videos
FROM youtube_staging
GROUP BY categoryId
ORDER BY total_videos DESC;
