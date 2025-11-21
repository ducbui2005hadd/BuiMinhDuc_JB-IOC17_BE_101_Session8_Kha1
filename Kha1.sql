CREATE TABLE order_detail (
    id SERIAL PRIMARY KEY,
    order_id INT,
    product_name VARCHAR(100),
    quantity INT,
    unit_price NUMERIC
);

INSERT INTO order_detail (order_id, product_name, quantity, unit_price)
VALUES  (101, 'Chuột máy tính', 2, 50.00),
        (101, 'Bàn phím cơ', 1, 100.00);

INSERT INTO order_detail (order_id, product_name, quantity, unit_price)
VALUES  (102, 'Lót chuột', 5, 10.00);

CREATE PROCEDURE calculate_order_total(
    order_id_input INT,
    OUT total NUMERIC
)
    LANGUAGE plpgsql
AS $$
BEGIN
    SELECT SUM(quantity * unit_price)
    INTO total
    FROM order_detail
    WHERE order_id = order_id_input;
    IF total IS NULL THEN
        total := 0;
    END IF;
END;
$$;

DO $$
    DECLARE
        v_result NUMERIC;
        v_order_id INT := 101;
    BEGIN
        CALL calculate_order_total(v_order_id, v_result);
        RAISE NOTICE 'Tổng giá trị của đơn hàng % là: %', v_order_id, v_result;
    END;
$$;