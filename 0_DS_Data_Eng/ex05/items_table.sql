SET ROLE kaykin;
CREATE TABLE items (
    product_id    INTEGER,
    category_id   BIGINT,
    category_code VARCHAR(50),
    brand         VARCHAR(50)
);

\copy items FROM './subject/item/item.csv' WITH (FORMAT csv, HEADER true)
