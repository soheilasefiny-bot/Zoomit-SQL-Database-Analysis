
USE [Zoomit.ir];
GO

-- =============================================
-- PART 1: BASIC SELECT QUERIES
-- =============================================

-- Query 1
SELECT * FROM Contents;
GO

-- Query 2
SELECT Title, Summary FROM Contents;
GO

-- Query 3
SELECT * FROM Contents
WHERE Status = 'Published';
GO

-- Query 4
SELECT * FROM Contents
WHERE Status = 'Draft';
GO

-- Query 5
SELECT * FROM Contents
WHERE AuthorID = 1;
GO

-- Query 6
SELECT * FROM Contents
WHERE ContentTypeID = 1;
GO

-- Query 7
SELECT * FROM Authors;
GO

-- Query 8
SELECT * FROM Categories;
GO

-- Query 9
SELECT * FROM Users;
GO

-- Query 10
SELECT * FROM Comments;
GO

-- Query 11
SELECT * FROM Tags;
GO

-- Query 12
SELECT * FROM Videos;
GO

-- Query 13
SELECT * FROM Media;
GO

-- Query 14
SELECT * FROM ContentMedia;
GO

-- Query 15
SELECT * FROM Table_1;
GO

-- Query 16
SELECT * FROM Table_2;
GO

-- Query 17
SELECT * FROM Contents
WHERE Title LIKE '%Samsung%';
GO

-- Query 18
SELECT * FROM Contents
WHERE Status = 'Published'
   OR Status = 'Draft';
GO

-- Query 19
SELECT * FROM Contents
WHERE Status = 'Published'
  AND ReadingTime > 5;
GO

-- Query 20
SELECT * FROM Contents
ORDER BY PublishDate DESC;
GO

-- Query 21
SELECT DISTINCT Status FROM Contents;
GO


-- =============================================
-- PART 2: INSERT QUERIES
-- =============================================

-- Query 22
IF NOT EXISTS (
    SELECT 1 FROM Users
    WHERE UserName = 'query_demo_user'
)
BEGIN
    INSERT INTO Users
        (UserName, Email, AccountStatus)
    VALUES
        ('query_demo_user',
         'query_demo_user@zoomit.test',
         'Active');
END;
GO

-- Query 23
IF NOT EXISTS (
    SELECT 1 FROM Tags
    WHERE TagName IN ('QueryDemoTag', 'SQL_Demo_Tag')
)
BEGIN
    INSERT INTO Tags (TagName)
    VALUES ('QueryDemoTag');
END;
GO

-- Query 24
IF NOT EXISTS (
    SELECT 1 FROM Categories
    WHERE CategoryID = 1000
)
BEGIN
    INSERT INTO Categories
        (CategoryID, CategoryName)
    VALUES
        (1000, 'QueryDemoCategory');
END;
GO

-- Query 25
IF NOT EXISTS (
    SELECT 1 FROM Authors
    WHERE AuthorID = 1000
)
BEGIN
    INSERT INTO Authors
        (AuthorID, FirstName, LastName)
    VALUES
        (1000, 'Query', 'Demo');
END;
GO


-- =============================================
-- PART 3: UPDATE QUERIES
-- =============================================

-- Query 26
UPDATE Users
SET AccountStatus = 'Inactive'
WHERE UserName = 'query_demo_user';
GO

-- Query 27
UPDATE Users
SET UserName = 'query_test_user'
WHERE UserName = 'query_demo_user';
GO

-- Query 28
UPDATE Tags
SET TagName = 'SQL_Demo_Tag'
WHERE TagName = 'QueryDemoTag';
GO


-- =============================================
-- PART 4: DELETE QUERIES
-- =============================================

-- Query 29
DELETE FROM Categories
WHERE CategoryID = 1000
  AND CategoryName = 'QueryDemoCategory';
GO

-- Query 30
DELETE FROM Users
WHERE UserName = 'query_test_user';
GO


-- =============================================
-- PART 5: REPORT QUERIES
-- =============================================


-- REPORT 1
-- Published News by Dalaram Soltanian
-- During the Last Month

SELECT
    Contents.ContentID,
    Contents.Title,
    Authors.FirstName,
    Authors.LastName,
    Contents.PublishDate,
    Contents.Status
FROM Contents
INNER JOIN Authors
    ON Contents.AuthorID = Authors.AuthorID
WHERE
    Authors.FirstName = 'Dalaram'
    AND Authors.LastName = 'SOLTANIAN'
    AND Contents.ContentTypeID = 1
    AND Contents.Status = 'Published'
    AND Contents.PublishDate >= DATEADD(MONTH, -1, GETDATE())
    AND Contents.PublishDate <= GETDATE();
GO


USE [Zoomit.ir];
GO

-- اصلاح دسته‌بندی Samsung Galaxy Review
DELETE FROM dbo.Table_2
WHERE ContentID = 6
AND CategoryID = 4;
GO

IF NOT EXISTS (
    SELECT 1
    FROM dbo.Table_2
    WHERE ContentID = 6
    AND CategoryID = 3
)
BEGIN
    SET IDENTITY_INSERT dbo.Table_2 ON;

    INSERT INTO dbo.Table_2 (ContentID, CategoryID)
    VALUES (6, 3);

    SET IDENTITY_INSERT dbo.Table_2 OFF;
END;
GO

-- حذف برچسب اشتباه Samsung از iPhone 17
DELETE FROM dbo.Table_1
WHERE ContentID = 5
AND TagID = 3;
GO

-- REPORT 2
-- Today's Videos in Samsung Smartphones Category

SELECT DISTINCT
    Contents.ContentID,
    Contents.Title,
    Categories.CategoryName,
    Tags.TagName,
    Videos.VideoURL,
    Videos.VideoPlatform,
    Videos.DurationSeconds,
    Contents.PublishDate
FROM Contents
INNER JOIN Videos
    ON Contents.ContentID = Videos.ContentID
INNER JOIN Table_1
    ON Contents.ContentID = Table_1.ContentID
INNER JOIN Tags
    ON Table_1.TagID = Tags.TagID
INNER JOIN Table_2
    ON Contents.ContentID = Table_2.ContentID
INNER JOIN Categories
    ON Table_2.CategoryID = Categories.CategoryID
WHERE
    Tags.TagName = 'Samsung'
    AND Categories.CategoryName = 'Smartphones'
    AND CAST(Contents.PublishDate AS DATE) = CAST(GETDATE() AS DATE);
GO

-- REPORT 3
-- News in Mobile, Laptop and Tablet Categories
-- Reading Time Under 10 Minutes
-- With Their Comments

SELECT
    Contents.ContentID,
    Contents.Title,
    Categories.CategoryName,
    Contents.ReadingTime,
    Comments.CommentText,
    Comments.CommentDate,
    Comments.CommentStatus
FROM Contents
INNER JOIN ContentTypes
    ON Contents.ContentTypeID = ContentTypes.ContentTypeID
INNER JOIN Table_2
    ON Contents.ContentID = Table_2.ContentID
INNER JOIN Categories
    ON Table_2.CategoryID = Categories.CategoryID
LEFT JOIN Comments
    ON Contents.ContentID = Comments.ContentID
WHERE
    ContentTypes.TypeName = 'News'
    AND Categories.CategoryName IN (
        'Mobile',
        'Smartphones',
        'Laptops',
        'Tablets'
    )
    AND Contents.ReadingTime < 10;
GO