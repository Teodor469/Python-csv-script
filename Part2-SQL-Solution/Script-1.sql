WITH cleaned_dataset_1 AS (
    SELECT 
        product_id,
        supplier_catalog_id,
        samples_size,
        SUBSTRING(supplier_catalog_id FROM 'ab[0-9]{4,6}|[0-9]+\.[0-9]+\.[A-Z]+') AS cleaned_catalog_id
    FROM dataset1
),
cleaned_dataset_2 AS (
    SELECT 
        supplier_catalog_id,
        "product name",
        samples_size,
        SUBSTRING(supplier_catalog_id FROM 'ab[0-9]{4,6}|[0-9]+\.[0-9]+\.[A-Z]+') AS cleaned_catalog_id,
        COALESCE(
            NULLIF(TRIM(samples_size), ''),
            SUBSTRING("product name" FROM '[0-9]+[a-zA-Zµ()\/]+')
        ) AS combined_size
    FROM dataset2
)
SELECT 
    cd1.product_id,
    cd2.cleaned_catalog_id AS supplier_catalog_id,
    CONCAT(
        'example product name - ',
        cd2.cleaned_catalog_id,
        ' - ',
        REGEXP_REPLACE(cd2.combined_size, ' ', '', 'g')
    ) AS "product name",
    REGEXP_REPLACE(
        REPLACE(cd2.combined_size, 'ul', 'µl'),
        '([0-9])([a-zA-Zµ])',
        '\1 \2',
        'g'
    ) AS sample_size
FROM cleaned_dataset_2 AS cd2
LEFT JOIN cleaned_dataset_1 AS cd1
    ON cd2.cleaned_catalog_id = cd1.cleaned_catalog_id
ORDER BY cd2.supplier_catalog_id;