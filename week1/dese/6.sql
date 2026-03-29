SELECT name FROM schools
    WHERE id IN (
        SELECT DISTINCT school_id FROM graduation_rates
        WHERE graduated = 100
    );
