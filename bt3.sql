CREATE OR REPLACE FUNCTION reduce_stock_after_sale()
RETURNS TRIGGER 
LANGUAGE plpgsql
AS $$
BEGIN
    -- 1. Trừ số lượng tồn kho (stock) trong bảng products
    -- Sử dụng OLD/NEW: NEW là bản ghi vừa được INSERT vào bảng sales.
    UPDATE products
    SET stock = stock - NEW.quantity
    WHERE product_id = NEW.product_id;
    
    -- Trả về NEW để hoàn tất thao tác INSERT
    RETURN NEW; 
END;
$$;

CREATE TRIGGER stock_reduction_trigger
AFTER INSERT ON sales
FOR EACH ROW
EXECUTE FUNCTION reduce_stock_after_sale();

UPDATE products SET stock = 10 WHERE product_id = 1;
UPDATE products SET stock = 5 WHERE product_id = 2;

SELECT name, stock FROM products WHERE product_id = 1; 

INSERT INTO sales (product_id, quantity) VALUES (1, 2);

SELECT name, stock FROM products WHERE product_id = 1;