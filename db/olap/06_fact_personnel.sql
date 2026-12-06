DO $$
BEGIN
    BEGIN
        CREATE SEQUENCE IF NOT EXISTS olap.seq_fact_personnel;

        CREATE TABLE IF NOT EXISTS olap.fact_personnel (
            id bigint NOT NULL DEFAULT nextval('olap.seq_fact_personnel') PRIMARY KEY,
            personnel_id bigint NOT NULL,
            shifts_count integer NOT NULL,
            work_hours numeric(18, 2) NOT NULL,
            salary_amount numeric(18, 2) NOT NULL,
            date_add timestamp NOT NULL DEFAULT now(),
            time_id bigint NOT NULL
        );

        ALTER SEQUENCE olap.seq_fact_personnel OWNED BY olap.fact_personnel.id;

        COMMENT ON TABLE olap.fact_personnel IS 'Факты: персонал';
        COMMENT ON COLUMN olap.fact_personnel.id IS 'Уникальный код';
        COMMENT ON COLUMN olap.fact_personnel.personnel_id IS 'Код сотрудника';
        COMMENT ON COLUMN olap.fact_personnel.salary_amount IS 'Размер зарплаты';
        COMMENT ON COLUMN olap.fact_personnel.shifts_count IS 'Количество смен';
        COMMENT ON COLUMN olap.fact_personnel.work_hours IS 'Отработанные часы';
        COMMENT ON COLUMN olap.fact_personnel.date_add IS 'Дата вставки';
        COMMENT ON COLUMN olap.fact_personnel.time_id IS 'Код временного отрезка';
    EXCEPTION
        WHEN OTHERS THEN
            RAISE NOTICE 'Ошибка при создании таблицы фактов персонала: %', sqlerrm;
            RAISE;
    END;

    BEGIN
        ALTER TABLE olap.fact_personnel
            ADD CONSTRAINT fk_fact_personnel_personnel FOREIGN KEY (personnel_id) REFERENCES olap.dim_personnel (id),
            ADD CONSTRAINT fk_fact_personnel_time FOREIGN KEY (time_id) REFERENCES olap.dim_time (id);
    EXCEPTION
        WHEN OTHERS THEN
            RAISE NOTICE 'Ошибка при создании связей: %', sqlerrm;
            RAISE;
    END;
END $$;
