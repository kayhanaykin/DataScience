for file in /media/sf_VM_Shared_Folder/subject/customer/*.csv; do
    [ -f "$file" ] || continue

    table=$(basename "$file" .csv)

    psql -d piscineds \
        -c "CREATE TABLE \"$table\" (
                event_time TIMESTAMPTZ,
                event_type VARCHAR(50),
                product_id INTEGER,
                price NUMERIC(10,2),
                user_id BIGINT,
                user_session UUID
            );" \
        -c "\copy \"$table\" FROM '$file' WITH (FORMAT csv, HEADER true)"
done