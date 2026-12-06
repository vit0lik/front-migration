DO $$
BEGIN
    BEGIN
        CREATE SEQUENCE IF NOT EXISTS olap.seq_fact_sales;

        CREATE TABLE IF NOT EXISTS olap.fact_sales (
            id bigint NOT NULL DEFAULT nextval('olap.seq_fact_sales') PRIMARY KEY,
            product_id bigint NOT NULL,
            category_id bigint NOT NULL,
            personnel_id bigint NOT NULL,
            storage_id bigint NOT NULL,
            company_id bigint NOT NULL,
            range_id bigint NOT NULL,
            quantity numeric(18, 4) NOT NULL,
            amount numeric(18, 2) NOT NULL,
            date_add timestamp NOT NULL DEFAULT now(),
            time_id bigint NOT NULL
        );

        ALTER SEQUENCE olap.seq_fact_sales OWNED BY olap.fact_sales.id;

        COMMENT ON TABLE olap.fact_sales IS 'Факты: продажи';
        COMMENT ON COLUMN olap.fact_sales.id IS 'Уникальный код';
        COMMENT ON COLUMN olap.fact_sales.product_id IS 'Код номенклатуры';
        COMMENT ON COLUMN olap.fact_sales.category_id IS 'Код группы номенклатуры';
        COMMENT ON COLUMN olap.fact_sales.personnel_id IS 'Код сотрудника';
        COMMENT ON COLUMN olap.fact_sales.storage_id IS 'Код склада';
        COMMENT ON COLUMN olap.fact_sales.company_id IS 'Код компании';
        COMMENT ON COLUMN olap.fact_sales.range_id IS 'Код единицы измерения';
        COMMENT ON COLUMN olap.fact_sales.quantity IS 'Количество';
        COMMENT ON COLUMN olap.fact_sales.amount IS 'Сумма';
        COMMENT ON COLUMN olap.fact_sales.date_add IS 'Дата вставки';
        COMMENT ON COLUMN olap.fact_sales.time_id IS 'Код временного отрезка';
    EXCEPTION
        WHEN OTHERS THEN
            RAISE NOTICE 'Ошибка при создании таблицы фактов продаж: %', sqlerrm;
            RAISE;
    END;

    BEGIN
        ALTER TABLE olap.fact_sales
            ADD CONSTRAINT fk_fact_sales_product FOREIGN KEY (product_id) REFERENCES olap.dim_products (id),
            ADD CONSTRAINT fk_fact_sales_category FOREIGN KEY (category_id) REFERENCES olap.dim_categories (id),
            ADD CONSTRAINT fk_fact_sales_personnel FOREIGN KEY (personnel_id) REFERENCES olap.dim_personnel (id),
            ADD CONSTRAINT fk_fact_sales_storage FOREIGN KEY (storage_id) REFERENCES olap.dim_storages (id),
            ADD CONSTRAINT fk_fact_sales_range FOREIGN KEY (range_id) REFERENCES olap.dim_ranges (id),
            ADD CONSTRAINT fk_fact_sales_time FOREIGN KEY (time_id) REFERENCES olap.dim_time (id);
    EXCEPTION
        WHEN OTHERS THEN
            RAISE NOTICE 'Ошибка при создании связей: %', sqlerrm;
            RAISE;
    END;
END $$;
