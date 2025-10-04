

--Exercise 3: Select All Main Categories and Their Subcategories

--Exercise:
--Select the name of the main categories (which have a NULL in the parent_id column) and the name of their direct subcategory (if one exists).
--Name the first column category and the second column subcategory.


CREATE TABLE Categories (
	Category_id INT PRIMARY KEY,
	name NVARCHAR(50),
	parent_id INT NULL
);

INSERT INTO Categories 
(category_id, name, parent_id) 
VALUES
(1,'Clothing', NULL),
(2, 'Electronics', NULL),
(3,'Men', 1),
(4,'Women' ,1),
(5, 'Mobiles', 2);

SELECT
	parent.name AS category,
	child.name AS subcategory
FROM
	Categories parent
LEFT JOIN Categories child
	ON parent.category_id = child.parent_id
WHERE parent.parent_id IS NULL;
