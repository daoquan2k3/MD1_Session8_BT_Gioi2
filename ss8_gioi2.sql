create table ss8_gioi2.products (
    id serial primary key ,
    name varchar(100),
    price numeric,
    discount_percent int
);

create or replace procedure ss8_gioi2.calculate_discount(
    p_id int,
    out p_final_price numeric
)language plpgsql
as $$
declare
    v_price numeric;
    v_discount_percent int;
    v_effectve_discount int;
begin
    select price, discount_percent
    into v_discount_percent, v_price
    from ss8_gioi2.products
    where id = p_id;

    if not found then
        raise exception 'sp vớ id % không tồn tại', p_id;
    end if;

    p_final_price := v_price -(v_price * v_effectve_discount / 100);

    update  ss8_gioi2.products
    set price = p_final_price
    where id = p_id;
end;
$$;

DO $$
    DECLARE
        final_price NUMERIC;
    BEGIN
        CALL ss8_gioi2.calculate_discount(2, final_price);
        RAISE NOTICE 'Final price for product 2: %', final_price;
    END;
$$;

SELECT * FROM ss8_gioi2.products;