CREATE TABLE data_2022_oct (
    event_time    TIMESTAMPTZ,
    event_type    VARCHAR(50),
    product_id    INTEGER,
    price         NUMERIC(10,2),
    user_id       BIGINT,
    user_session  UUID
);

\copy data_2022_oct FROM '/media/sf_VM_Shared_Folder/subject/customer/data_2022_oct.csv' WITH (FORMAT csv, HEADER true)

ALTER DATABASE piscineds SET timezone TO 'UTC';