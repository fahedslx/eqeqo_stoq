\c cholitochill;
-- select
--   *
-- from
--   storage.supplies
-- order
--   by name;

SELECT name AS product_name, recipe_id
FROM storage.supplies
WHERE recipe_id IS NOT NULL;

SELECT name AS product_name, recipe_id
FROM storage.supplies
WHERE recipe_id IS NULL;
