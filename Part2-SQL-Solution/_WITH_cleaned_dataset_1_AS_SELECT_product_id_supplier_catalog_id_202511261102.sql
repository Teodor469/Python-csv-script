INSERT INTO "WITH cleaned_dataset_1 AS (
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
        ""product name"",
        samples_size,
        SUBSTRING(supplier_catalog_id FROM 'ab[0-9]{4,6}|[0-9]+\.[0-9]+\.[A-Z]+') AS cleaned_catalog_id,
        COALESCE(
            NULLIF(TRIM(samples_size), ''),
            SUBSTRING(""product name"" FROM '[0-9]+[a-zA-Zµ()\/]+')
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
    ) AS ""product name"",
    REGEXP_REPLACE(
        REPLACE(cd2.combined_size, 'ul', 'µl'),
        '([0-9])([a-zA-Zµ])',
        '\1 \2',
        'g'
    ) AS sample_size
FROM cleaned_dataset_2 AS cd2
LEFT JOIN cleaned_dataset_1 AS cd1
    ON cd2.cleaned_catalog_id = cd1.cleaned_catalog_id
ORDER BY cd2.supplier_catalog_id" (product_id,supplier_catalog_id,"product name",sample_size) VALUES
	 (724904,'10458.1.AP','example product name - 10458.1.AP - 150ul','150 µl'),
	 (NULL,'ab117464','example product name - ab117464 - 100µl','100 µl'),
	 (NULL,'ab127519','example product name - ab127519 - 100µl','100 µl'),
	 (517759,'ab139792','example product name - ab139792 - 50µg','50 µg'),
	 (517759,'ab139792','example product name - ab139792 - 50µg','50 µg'),
	 (517759,'ab139792','example product name - ab139792 - 50µg','50 µg'),
	 (517759,'ab139792','example product name - ab139792 - 50µg','50 µg'),
	 (544471,'ab142707','example product name - ab142707 - 1mg','1 mg'),
	 (544750,'ab142870','example product name - ab142870 - 25mg','25 mg'),
	 (34656119,'ab144817','example product name - ab144817 - 50mg','50 mg');
INSERT INTO "WITH cleaned_dataset_1 AS (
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
        ""product name"",
        samples_size,
        SUBSTRING(supplier_catalog_id FROM 'ab[0-9]{4,6}|[0-9]+\.[0-9]+\.[A-Z]+') AS cleaned_catalog_id,
        COALESCE(
            NULLIF(TRIM(samples_size), ''),
            SUBSTRING(""product name"" FROM '[0-9]+[a-zA-Zµ()\/]+')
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
    ) AS ""product name"",
    REGEXP_REPLACE(
        REPLACE(cd2.combined_size, 'ul', 'µl'),
        '([0-9])([a-zA-Zµ])',
        '\1 \2',
        'g'
    ) AS sample_size
FROM cleaned_dataset_2 AS cd2
LEFT JOIN cleaned_dataset_1 AS cd1
    ON cd2.cleaned_catalog_id = cd1.cleaned_catalog_id
ORDER BY cd2.supplier_catalog_id" (product_id,supplier_catalog_id,"product name",sample_size) VALUES
	 (34656119,'ab144817','example product name - ab144817 - 50mg','50 mg'),
	 (537058,'ab150156','example product name - ab150156 - 500µg','500 µg'),
	 (537058,'ab150156','example product name - ab150156 - 500µg','500 µg'),
	 (537058,'ab150156','example product name - ab150156 - 500µg','500 µg'),
	 (537058,'ab150156','example product name - ab150156 - 500µg','500 µg'),
	 (532045,'ab150687','example product name - ab150687 - 100Unit(s)','100 Unit(s)'),
	 (659823,'ab155085','example product name - ab155085 - 100ul','100 µl'),
	 (659823,'ab155085','example product name - ab155085 - 100ul','100 µl'),
	 (659823,'ab155085','example product name - ab155085 - 100ul','100 µl'),
	 (659823,'ab155085','example product name - ab155085 - 100ul','100 µl');
INSERT INTO "WITH cleaned_dataset_1 AS (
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
        ""product name"",
        samples_size,
        SUBSTRING(supplier_catalog_id FROM 'ab[0-9]{4,6}|[0-9]+\.[0-9]+\.[A-Z]+') AS cleaned_catalog_id,
        COALESCE(
            NULLIF(TRIM(samples_size), ''),
            SUBSTRING(""product name"" FROM '[0-9]+[a-zA-Zµ()\/]+')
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
    ) AS ""product name"",
    REGEXP_REPLACE(
        REPLACE(cd2.combined_size, 'ul', 'µl'),
        '([0-9])([a-zA-Zµ])',
        '\1 \2',
        'g'
    ) AS sample_size
FROM cleaned_dataset_2 AS cd2
LEFT JOIN cleaned_dataset_1 AS cd1
    ON cd2.cleaned_catalog_id = cd1.cleaned_catalog_id
ORDER BY cd2.supplier_catalog_id" (product_id,supplier_catalog_id,"product name",sample_size) VALUES
	 (NULL,'ab155094','example product name - ab155094 - 150µl','150 µl'),
	 (514133,'ab155427','example product name - ab155427 - 96Test(s)','96 Test(s)'),
	 (NULL,'ab155880','example product name - ab155880 - 1000000Cell(s)','1000000 Cell(s)'),
	 (NULL,'ab157174','example product name - ab157174 - 96Unit(s)','96 Unit(s)'),
	 (105402065,'ab157832','example product name - ab157832 - 10µg','10 µg'),
	 (105402065,'ab157832','example product name - ab157832 - 10µg','10 µg'),
	 (558674,'ab167966','example product name - ab167966 - 5µg','5 µg'),
	 (558674,'ab167966','example product name - ab167966 - 5µg','5 µg'),
	 (137880099,'ab178397','example product name - ab178397 - 100ul','100 µl'),
	 (561835,'ab190688','example product name - ab190688 - 100ul','100 µl');
INSERT INTO "WITH cleaned_dataset_1 AS (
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
        ""product name"",
        samples_size,
        SUBSTRING(supplier_catalog_id FROM 'ab[0-9]{4,6}|[0-9]+\.[0-9]+\.[A-Z]+') AS cleaned_catalog_id,
        COALESCE(
            NULLIF(TRIM(samples_size), ''),
            SUBSTRING(""product name"" FROM '[0-9]+[a-zA-Zµ()\/]+')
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
    ) AS ""product name"",
    REGEXP_REPLACE(
        REPLACE(cd2.combined_size, 'ul', 'µl'),
        '([0-9])([a-zA-Zµ])',
        '\1 \2',
        'g'
    ) AS sample_size
FROM cleaned_dataset_2 AS cd2
LEFT JOIN cleaned_dataset_1 AS cd1
    ON cd2.cleaned_catalog_id = cd1.cleaned_catalog_id
ORDER BY cd2.supplier_catalog_id" (product_id,supplier_catalog_id,"product name",sample_size) VALUES
	 (561835,'ab190688','example product name - ab190688 - 100ul','100 µl'),
	 (561835,'ab190688','example product name - ab190688 - 100ul','100 µl'),
	 (561835,'ab190688','example product name - ab190688 - 100ul','100 µl'),
	 (494819,'ab193255','example product name - ab193255 - 100ml','100 ml'),
	 (508728,'ab194215','example product name - ab194215 - 1mg','1 mg'),
	 (NULL,'ab195862','example product name - ab195862 - 1000000Cell(s)','1000000 Cell(s)'),
	 (NULL,'ab196361','example product name - ab196361 - 10Test(s)','10 Test(s)'),
	 (589696,'ab197988','example product name - ab197988 - 100ul','100 µl'),
	 (589696,'ab197988','example product name - ab197988 - 100ul','100 µl'),
	 (589696,'ab197988','example product name - ab197988 - 100ul','100 µl');
INSERT INTO "WITH cleaned_dataset_1 AS (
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
        ""product name"",
        samples_size,
        SUBSTRING(supplier_catalog_id FROM 'ab[0-9]{4,6}|[0-9]+\.[0-9]+\.[A-Z]+') AS cleaned_catalog_id,
        COALESCE(
            NULLIF(TRIM(samples_size), ''),
            SUBSTRING(""product name"" FROM '[0-9]+[a-zA-Zµ()\/]+')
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
    ) AS ""product name"",
    REGEXP_REPLACE(
        REPLACE(cd2.combined_size, 'ul', 'µl'),
        '([0-9])([a-zA-Zµ])',
        '\1 \2',
        'g'
    ) AS sample_size
FROM cleaned_dataset_2 AS cd2
LEFT JOIN cleaned_dataset_1 AS cd1
    ON cd2.cleaned_catalog_id = cd1.cleaned_catalog_id
ORDER BY cd2.supplier_catalog_id" (product_id,supplier_catalog_id,"product name",sample_size) VALUES
	 (589696,'ab197988','example product name - ab197988 - 100ul','100 µl'),
	 (593680,'ab20001','example product name - ab20001 - 250ul','250 µl'),
	 (NULL,'ab209940','example product name - ab209940 - 50µg','50 µg'),
	 (589030,'ab211296','example product name - ab211296 - 50µg','50 µg'),
	 (589030,'ab211296','example product name - ab211296 - 50µg','50 µg'),
	 (589030,'ab211296','example product name - ab211296 - 50µg','50 µg'),
	 (589030,'ab211296','example product name - ab211296 - 50µg','50 µg'),
	 (73249058,'ab229367','example product name - ab229367 - 20µg','20 µg'),
	 (73249058,'ab229367','example product name - ab229367 - 20µg','20 µg'),
	 (73249058,'ab229367','example product name - ab229367 - 20µg','20 µg');
INSERT INTO "WITH cleaned_dataset_1 AS (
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
        ""product name"",
        samples_size,
        SUBSTRING(supplier_catalog_id FROM 'ab[0-9]{4,6}|[0-9]+\.[0-9]+\.[A-Z]+') AS cleaned_catalog_id,
        COALESCE(
            NULLIF(TRIM(samples_size), ''),
            SUBSTRING(""product name"" FROM '[0-9]+[a-zA-Zµ()\/]+')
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
    ) AS ""product name"",
    REGEXP_REPLACE(
        REPLACE(cd2.combined_size, 'ul', 'µl'),
        '([0-9])([a-zA-Zµ])',
        '\1 \2',
        'g'
    ) AS sample_size
FROM cleaned_dataset_2 AS cd2
LEFT JOIN cleaned_dataset_1 AS cd1
    ON cd2.cleaned_catalog_id = cd1.cleaned_catalog_id
ORDER BY cd2.supplier_catalog_id" (product_id,supplier_catalog_id,"product name",sample_size) VALUES
	 (73249058,'ab229367','example product name - ab229367 - 20µg','20 µg'),
	 (11566000,'ab239964','example product name - ab239964 - 100µg','100 µg'),
	 (NULL,'ab240624','example product name - ab240624 - 1000000Cell(s)','1000000 Cell(s)'),
	 (34658091,'ab241888','example product name - ab241888 - 96Unit(s)','96 Unit(s)'),
	 (34658255,'ab244059','example product name - ab244059 - 96Unit(s)','96 Unit(s)'),
	 (34659454,'ab249760','example product name - ab249760 - 1mg','1 mg'),
	 (34659454,'ab249760','example product name - ab249760 - 1mg','1 mg'),
	 (34659454,'ab249760','example product name - ab249760 - 1mg','1 mg'),
	 (34659454,'ab249760','example product name - ab249760 - 1mg','1 mg'),
	 (11576686,'ab254481','example product name - ab254481 - 250mg','250 mg');
INSERT INTO "WITH cleaned_dataset_1 AS (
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
        ""product name"",
        samples_size,
        SUBSTRING(supplier_catalog_id FROM 'ab[0-9]{4,6}|[0-9]+\.[0-9]+\.[A-Z]+') AS cleaned_catalog_id,
        COALESCE(
            NULLIF(TRIM(samples_size), ''),
            SUBSTRING(""product name"" FROM '[0-9]+[a-zA-Zµ()\/]+')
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
    ) AS ""product name"",
    REGEXP_REPLACE(
        REPLACE(cd2.combined_size, 'ul', 'µl'),
        '([0-9])([a-zA-Zµ])',
        '\1 \2',
        'g'
    ) AS sample_size
FROM cleaned_dataset_2 AS cd2
LEFT JOIN cleaned_dataset_1 AS cd1
    ON cd2.cleaned_catalog_id = cd1.cleaned_catalog_id
ORDER BY cd2.supplier_catalog_id" (product_id,supplier_catalog_id,"product name",sample_size) VALUES
	 (NULL,'ab255468','example product name - ab255468 - 250µg','250 µg'),
	 (34645742,'ab266090','example product name - ab266090 - 1000000Cells/Vial','1000000 Cells/Vial'),
	 (34645961,'ab266402','example product name - ab266402 - 1000000Cells/Vial','1000000 Cells/Vial'),
	 (73252506,'ab266414','example product name - ab266414 - 1Vial(s)','1 Vial(s)'),
	 (34646424,'ab267036','example product name - ab267036 - 1000000Cells/Vial','1000000 Cells/Vial'),
	 (105399407,'ab270081','example product name - ab270081 - 250µg','250 µg'),
	 (105399407,'ab270081','example product name - ab270081 - 250µg','250 µg'),
	 (105399407,'ab270081','example product name - ab270081 - 250µg','250 µg'),
	 (105399407,'ab270081','example product name - ab270081 - 250µg','250 µg'),
	 (73260643,'ab276439','example product name - ab276439 - 20µg','20 µg');
INSERT INTO "WITH cleaned_dataset_1 AS (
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
        ""product name"",
        samples_size,
        SUBSTRING(supplier_catalog_id FROM 'ab[0-9]{4,6}|[0-9]+\.[0-9]+\.[A-Z]+') AS cleaned_catalog_id,
        COALESCE(
            NULLIF(TRIM(samples_size), ''),
            SUBSTRING(""product name"" FROM '[0-9]+[a-zA-Zµ()\/]+')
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
    ) AS ""product name"",
    REGEXP_REPLACE(
        REPLACE(cd2.combined_size, 'ul', 'µl'),
        '([0-9])([a-zA-Zµ])',
        '\1 \2',
        'g'
    ) AS sample_size
FROM cleaned_dataset_2 AS cd2
LEFT JOIN cleaned_dataset_1 AS cd1
    ON cd2.cleaned_catalog_id = cd1.cleaned_catalog_id
ORDER BY cd2.supplier_catalog_id" (product_id,supplier_catalog_id,"product name",sample_size) VALUES
	 (73275269,'ab277024','example product name - ab277024 - 200µg','200 µg'),
	 (73275521,'ab278602','example product name - ab278602 - 10Test(s)','10 Test(s)'),
	 (73275521,'ab278602','example product name - ab278602 - 10Test(s)','10 Test(s)'),
	 (73275521,'ab278602','example product name - ab278602 - 10Test(s)','10 Test(s)'),
	 (73275521,'ab278602','example product name - ab278602 - 10Test(s)','10 Test(s)'),
	 (73261802,'ab278739','example product name - ab278739 - 10Test(s)','10 Test(s)'),
	 (73261802,'ab278739','example product name - ab278739 - 10Test(s)','10 Test(s)'),
	 (34654353,'ab279894','example product name - ab279894 - 96Test(s)','96 Test(s)'),
	 (73262113,'ab280374','example product name - ab280374 - 100µg','100 µg'),
	 (73262113,'ab280374','example product name - ab280374 - 100µg','100 µg');
INSERT INTO "WITH cleaned_dataset_1 AS (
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
        ""product name"",
        samples_size,
        SUBSTRING(supplier_catalog_id FROM 'ab[0-9]{4,6}|[0-9]+\.[0-9]+\.[A-Z]+') AS cleaned_catalog_id,
        COALESCE(
            NULLIF(TRIM(samples_size), ''),
            SUBSTRING(""product name"" FROM '[0-9]+[a-zA-Zµ()\/]+')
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
    ) AS ""product name"",
    REGEXP_REPLACE(
        REPLACE(cd2.combined_size, 'ul', 'µl'),
        '([0-9])([a-zA-Zµ])',
        '\1 \2',
        'g'
    ) AS sample_size
FROM cleaned_dataset_2 AS cd2
LEFT JOIN cleaned_dataset_1 AS cd1
    ON cd2.cleaned_catalog_id = cd1.cleaned_catalog_id
ORDER BY cd2.supplier_catalog_id" (product_id,supplier_catalog_id,"product name",sample_size) VALUES
	 (73262113,'ab280374','example product name - ab280374 - 100µg','100 µg'),
	 (73262113,'ab280374','example product name - ab280374 - 100µg','100 µg'),
	 (73262471,'ab281259','example product name - ab281259 - 1mg','1 mg'),
	 (73262471,'ab281259','example product name - ab281259 - 1mg','1 mg'),
	 (73262471,'ab281259','example product name - ab281259 - 1mg','1 mg'),
	 (73262471,'ab281259','example product name - ab281259 - 1mg','1 mg'),
	 (73262676,'ab281802','example product name - ab281802 - 10µg','10 µg'),
	 (73262676,'ab281802','example product name - ab281802 - 10µg','10 µg'),
	 (73262676,'ab281802','example product name - ab281802 - 10µg','10 µg'),
	 (73262676,'ab281802','example product name - ab281802 - 10µg','10 µg');
INSERT INTO "WITH cleaned_dataset_1 AS (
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
        ""product name"",
        samples_size,
        SUBSTRING(supplier_catalog_id FROM 'ab[0-9]{4,6}|[0-9]+\.[0-9]+\.[A-Z]+') AS cleaned_catalog_id,
        COALESCE(
            NULLIF(TRIM(samples_size), ''),
            SUBSTRING(""product name"" FROM '[0-9]+[a-zA-Zµ()\/]+')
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
    ) AS ""product name"",
    REGEXP_REPLACE(
        REPLACE(cd2.combined_size, 'ul', 'µl'),
        '([0-9])([a-zA-Zµ])',
        '\1 \2',
        'g'
    ) AS sample_size
FROM cleaned_dataset_2 AS cd2
LEFT JOIN cleaned_dataset_1 AS cd1
    ON cd2.cleaned_catalog_id = cd1.cleaned_catalog_id
ORDER BY cd2.supplier_catalog_id" (product_id,supplier_catalog_id,"product name",sample_size) VALUES
	 (100426692,'ab286253','example product name - ab286253 - 1000000Cell(s)','1000000 Cell(s)'),
	 (100426668,'ab286265','example product name - ab286265 - 1000000Cell(s)','1000000 Cell(s)'),
	 (100426980,'ab286325','example product name - ab286325 - 1000000Cell(s)','1000000 Cell(s)'),
	 (100427426,'ab286419','example product name - ab286419 - 1000000Cell(s)','1000000 Cell(s)'),
	 (100427392,'ab286430','example product name - ab286430 - 1000000Cell(s)','1000000 Cell(s)'),
	 (100427430,'ab286562','example product name - ab286562 - 1000000Cell(s)','1000000 Cell(s)'),
	 (100427376,'ab286566','example product name - ab286566 - 1000000Cell(s)','1000000 Cell(s)'),
	 (100427534,'ab286603','example product name - ab286603 - 1000000Cell(s)','1000000 Cell(s)'),
	 (100427460,'ab286624','example product name - ab286624 - 1000000cells','1000000 cells'),
	 (100427118,'ab286639','example product name - ab286639 - 1000000Cell(s)','1000000 Cell(s)');
INSERT INTO "WITH cleaned_dataset_1 AS (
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
        ""product name"",
        samples_size,
        SUBSTRING(supplier_catalog_id FROM 'ab[0-9]{4,6}|[0-9]+\.[0-9]+\.[A-Z]+') AS cleaned_catalog_id,
        COALESCE(
            NULLIF(TRIM(samples_size), ''),
            SUBSTRING(""product name"" FROM '[0-9]+[a-zA-Zµ()\/]+')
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
    ) AS ""product name"",
    REGEXP_REPLACE(
        REPLACE(cd2.combined_size, 'ul', 'µl'),
        '([0-9])([a-zA-Zµ])',
        '\1 \2',
        'g'
    ) AS sample_size
FROM cleaned_dataset_2 AS cd2
LEFT JOIN cleaned_dataset_1 AS cd1
    ON cd2.cleaned_catalog_id = cd1.cleaned_catalog_id
ORDER BY cd2.supplier_catalog_id" (product_id,supplier_catalog_id,"product name",sample_size) VALUES
	 (100426410,'ab286655','example product name - ab286655 - 1000000Cell(s)','1000000 Cell(s)'),
	 (100427074,'ab286663','example product name - ab286663 - 1000000Cell(s)','1000000 Cell(s)'),
	 (100427260,'ab286681','example product name - ab286681 - 1000000Cell(s)','1000000 Cell(s)'),
	 (100427262,'ab286682','example product name - ab286682 - 1000000Cell(s)','1000000 Cell(s)'),
	 (100427270,'ab286685','example product name - ab286685 - 1000000Cell(s)','1000000 Cell(s)'),
	 (100427540,'ab286760','example product name - ab286760 - 1000000Cell(s)','1000000 Cell(s)'),
	 (100427510,'ab286768','example product name - ab286768 - 1000000Cell(s)','1000000 Cell(s)'),
	 (100426686,'ab286769','example product name - ab286769 - 1000000Cell(s)','1000000 Cell(s)'),
	 (500930,'ab2872','example product name - ab2872 - 100µg','100 µg'),
	 (500930,'ab287210','example product name - ab287210 - 100µg','100 µg');
INSERT INTO "WITH cleaned_dataset_1 AS (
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
        ""product name"",
        samples_size,
        SUBSTRING(supplier_catalog_id FROM 'ab[0-9]{4,6}|[0-9]+\.[0-9]+\.[A-Z]+') AS cleaned_catalog_id,
        COALESCE(
            NULLIF(TRIM(samples_size), ''),
            SUBSTRING(""product name"" FROM '[0-9]+[a-zA-Zµ()\/]+')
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
    ) AS ""product name"",
    REGEXP_REPLACE(
        REPLACE(cd2.combined_size, 'ul', 'µl'),
        '([0-9])([a-zA-Zµ])',
        '\1 \2',
        'g'
    ) AS sample_size
FROM cleaned_dataset_2 AS cd2
LEFT JOIN cleaned_dataset_1 AS cd1
    ON cd2.cleaned_catalog_id = cd1.cleaned_catalog_id
ORDER BY cd2.supplier_catalog_id" (product_id,supplier_catalog_id,"product name",sample_size) VALUES
	 (73268581,'ab305038','example product name - ab305038 - 1mg','1 mg'),
	 (73268581,'ab305038','example product name - ab305038 - 1mg','1 mg'),
	 (73268581,'ab305038','example product name - ab305038 - 3050381mg','3050381 mg'),
	 (73268581,'ab305038','example product name - ab305038 - 3050381mg','3050381 mg'),
	 (100435516,'ab307288','example product name - ab307288 - 1ml','1 ml'),
	 (100445490,'ab307589','example product name - ab307589 - 100ul','100 µl'),
	 (100503199,'ab308009','example product name - ab308009 - 100µg','100 µg'),
	 (100443018,'ab308439','example product name - ab308439 - 10ul','10 µl'),
	 (100440398,'ab309568','example product name - ab309568 - 1mg','1 mg'),
	 (100451134,'ab312368','example product name - ab312368 - 100ul','100 µl');
INSERT INTO "WITH cleaned_dataset_1 AS (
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
        ""product name"",
        samples_size,
        SUBSTRING(supplier_catalog_id FROM 'ab[0-9]{4,6}|[0-9]+\.[0-9]+\.[A-Z]+') AS cleaned_catalog_id,
        COALESCE(
            NULLIF(TRIM(samples_size), ''),
            SUBSTRING(""product name"" FROM '[0-9]+[a-zA-Zµ()\/]+')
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
    ) AS ""product name"",
    REGEXP_REPLACE(
        REPLACE(cd2.combined_size, 'ul', 'µl'),
        '([0-9])([a-zA-Zµ])',
        '\1 \2',
        'g'
    ) AS sample_size
FROM cleaned_dataset_2 AS cd2
LEFT JOIN cleaned_dataset_1 AS cd1
    ON cd2.cleaned_catalog_id = cd1.cleaned_catalog_id
ORDER BY cd2.supplier_catalog_id" (product_id,supplier_catalog_id,"product name",sample_size) VALUES
	 (100452316,'ab313012','example product name - ab313012 - 100ul','100 µl'),
	 (100430074,'ab314604','example product name - ab314604 - 96Unit(s)','96 Unit(s)'),
	 (100454014,'ab315205','example product name - ab315205 - 100ul','100 µl'),
	 (100444624,'ab315238','example product name - ab315238 - 10ul','10 µl'),
	 (NULL,'ab315263','example product name - ab315263 - 100µg','100 µg'),
	 (100459106,'ab316045','example product name - ab316045 - 100µg','100 µg'),
	 (100437174,'ab316265','example product name - ab316265 - 1ml','1 ml'),
	 (NULL,'ab321977','example product name - ab321977 - 1000000Cell(s)','1000000 Cell(s)'),
	 (NULL,'ab327609','example product name - ab327609 - 1mg','1 mg'),
	 (NULL,'ab341428','example product name - ab341428 - 1000000Cell(s)','1000000 Cell(s)');
INSERT INTO "WITH cleaned_dataset_1 AS (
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
        ""product name"",
        samples_size,
        SUBSTRING(supplier_catalog_id FROM 'ab[0-9]{4,6}|[0-9]+\.[0-9]+\.[A-Z]+') AS cleaned_catalog_id,
        COALESCE(
            NULLIF(TRIM(samples_size), ''),
            SUBSTRING(""product name"" FROM '[0-9]+[a-zA-Zµ()\/]+')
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
    ) AS ""product name"",
    REGEXP_REPLACE(
        REPLACE(cd2.combined_size, 'ul', 'µl'),
        '([0-9])([a-zA-Zµ])',
        '\1 \2',
        'g'
    ) AS sample_size
FROM cleaned_dataset_2 AS cd2
LEFT JOIN cleaned_dataset_1 AS cd1
    ON cd2.cleaned_catalog_id = cd1.cleaned_catalog_id
ORDER BY cd2.supplier_catalog_id" (product_id,supplier_catalog_id,"product name",sample_size) VALUES
	 (NULL,'ab367294','example product name - ab367294 - 96Test(s)','96 Test(s)'),
	 (NULL,'ab371553','example product name - ab371553 - 100µl','100 µl'),
	 (NULL,'ab381213','example product name - ab381213 - 100µl','100 µl'),
	 (NULL,'ab383231','example product name - ab383231 - 250µg','250 µg'),
	 (NULL,'ab427204','example product name - ab427204 - 1000000Cell(s)','1000000 Cell(s)'),
	 (NULL,'ab435427','example product name - ab435427 - 2µg','2 µg'),
	 (NULL,'ab449867','example product name - ab449867 - 100Unit(s)','100 Unit(s)'),
	 (495792,'ab46034','example product name - ab46034 - 96Test(s)','96 Test(s)'),
	 (NULL,'ab497353','example product name - ab497353 - 1ml','1 ml'),
	 (NULL,'ab507814','example product name - ab507814 - 10Test(s)','10 Test(s)');
INSERT INTO "WITH cleaned_dataset_1 AS (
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
        ""product name"",
        samples_size,
        SUBSTRING(supplier_catalog_id FROM 'ab[0-9]{4,6}|[0-9]+\.[0-9]+\.[A-Z]+') AS cleaned_catalog_id,
        COALESCE(
            NULLIF(TRIM(samples_size), ''),
            SUBSTRING(""product name"" FROM '[0-9]+[a-zA-Zµ()\/]+')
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
    ) AS ""product name"",
    REGEXP_REPLACE(
        REPLACE(cd2.combined_size, 'ul', 'µl'),
        '([0-9])([a-zA-Zµ])',
        '\1 \2',
        'g'
    ) AS sample_size
FROM cleaned_dataset_2 AS cd2
LEFT JOIN cleaned_dataset_1 AS cd1
    ON cd2.cleaned_catalog_id = cd1.cleaned_catalog_id
ORDER BY cd2.supplier_catalog_id" (product_id,supplier_catalog_id,"product name",sample_size) VALUES
	 (NULL,'ab522771','example product name - ab522771 - 100µl','100 µl'),
	 (NULL,'ab553498','example product name - ab553498 - 1Vial(s)','1 Vial(s)'),
	 (NULL,'ab585496','example product name - ab585496 - 100µl','100 µl'),
	 (NULL,'ab586006','example product name - ab586006 - 100µg','100 µg'),
	 (NULL,'ab611928','example product name - ab611928 - 100µl','100 µl'),
	 (504526,'ab62494','example product name - ab62494 - 100µg','100 µg'),
	 (504526,'ab624941','example product name - ab624941 - 100µg','100 µg'),
	 (NULL,'ab649565','example product name - ab649565 - 20µg','20 µg'),
	 (NULL,'ab651473','example product name - ab651473 - 20µg','20 µg'),
	 (NULL,'ab654374','example product name - ab654374 - 100µg','100 µg');
INSERT INTO "WITH cleaned_dataset_1 AS (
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
        ""product name"",
        samples_size,
        SUBSTRING(supplier_catalog_id FROM 'ab[0-9]{4,6}|[0-9]+\.[0-9]+\.[A-Z]+') AS cleaned_catalog_id,
        COALESCE(
            NULLIF(TRIM(samples_size), ''),
            SUBSTRING(""product name"" FROM '[0-9]+[a-zA-Zµ()\/]+')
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
    ) AS ""product name"",
    REGEXP_REPLACE(
        REPLACE(cd2.combined_size, 'ul', 'µl'),
        '([0-9])([a-zA-Zµ])',
        '\1 \2',
        'g'
    ) AS sample_size
FROM cleaned_dataset_2 AS cd2
LEFT JOIN cleaned_dataset_1 AS cd1
    ON cd2.cleaned_catalog_id = cd1.cleaned_catalog_id
ORDER BY cd2.supplier_catalog_id" (product_id,supplier_catalog_id,"product name",sample_size) VALUES
	 (NULL,'ab655088','example product name - ab655088 - 500µg','500 µg'),
	 (NULL,'ab656355','example product name - ab656355 - 1Unit(s)','1 Unit(s)'),
	 (NULL,'ab669036','example product name - ab669036 - 20µg','20 µg'),
	 (NULL,'ab710036','example product name - ab710036 - 1000000Cell(s)','1000000 Cell(s)'),
	 (NULL,'ab756469','example product name - ab756469 - 1mg','1 mg'),
	 (NULL,'ab776283','example product name - ab776283 - 10µg','10 µg'),
	 (NULL,'ab782934','example product name - ab782934 - 96Test(s)','96 Test(s)'),
	 (NULL,'ab802555','example product name - ab802555 - 250mg','250 mg'),
	 (NULL,'ab835949','example product name - ab835949 - 5µg','5 µg'),
	 (NULL,'ab872122','example product name - ab872122 - 1000000Cell(s)','1000000 Cell(s)');
INSERT INTO "WITH cleaned_dataset_1 AS (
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
        ""product name"",
        samples_size,
        SUBSTRING(supplier_catalog_id FROM 'ab[0-9]{4,6}|[0-9]+\.[0-9]+\.[A-Z]+') AS cleaned_catalog_id,
        COALESCE(
            NULLIF(TRIM(samples_size), ''),
            SUBSTRING(""product name"" FROM '[0-9]+[a-zA-Zµ()\/]+')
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
    ) AS ""product name"",
    REGEXP_REPLACE(
        REPLACE(cd2.combined_size, 'ul', 'µl'),
        '([0-9])([a-zA-Zµ])',
        '\1 \2',
        'g'
    ) AS sample_size
FROM cleaned_dataset_2 AS cd2
LEFT JOIN cleaned_dataset_1 AS cd1
    ON cd2.cleaned_catalog_id = cd1.cleaned_catalog_id
ORDER BY cd2.supplier_catalog_id" (product_id,supplier_catalog_id,"product name",sample_size) VALUES
	 (NULL,'ab902597','example product name - ab902597 - 96Unit(s)','96 Unit(s)'),
	 (NULL,'ab912053','example product name - ab912053 - 10µg','10 µg'),
	 (NULL,'ab912670','example product name - ab912670 - 100µl','100 µl'),
	 (502649,'ab91450','example product name - ab91450 - 200ul','200 µl'),
	 (NULL,'ab918116','example product name - ab918116 - 1mg','1 mg'),
	 (NULL,'ab924250','example product name - ab924250 - 1000000Cells/Vial','1000000 Cells/Vial'),
	 (NULL,'ab951205','example product name - ab951205 - 100µg','100 µg'),
	 (NULL,'ab994752','example product name - ab994752 - 1mg','1 mg'),
	 (NULL,'ab995115','example product name - ab995115 - 50µg','50 µg'),
	 (NULL,'ab995262','example product name - ab995262 - 1000000Cell(s)','1000000 Cell(s)');
