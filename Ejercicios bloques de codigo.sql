
- IF: 3 
- FOR: 3 
- IF + FOR: 4 
- WHILE: 5 
- CASE: 5 



-- 1. IF comprobar si un numero es positivo

DO $$
DECLARE
    numero INTEGER := 12;
BEGIN
    IF numero > 0 THEN
        RAISE NOTICE 'El numero % es positivo', numero;
    END IF;
END $$;



-- 2. IF determinar si una persona es mayor de edad

DO $$
DECLARE
    edad INTEGER := 20;
BEGIN
    IF edad >= 18 THEN
        RAISE NOTICE 'Es mayor de edad';
    ELSE
        RAISE NOTICE 'Es menor de edad';
    END IF;
END $$;



-- 3. IF identificar si un numero es par o impar

DO $$
DECLARE
    numero INTEGER := 17;
BEGIN
    IF numero % 2 = 0 THEN
        RAISE NOTICE 'El numero % es par', numero;
    ELSE
        RAISE NOTICE 'El numero % es impar', numero;
    END IF;
END $$;



-- 4. FOR mostrar los numeros del 1 al 5

DO $$
DECLARE
    i INTEGER;
BEGIN
    FOR i IN 1..5 LOOP
        RAISE NOTICE 'Numero: %', i;
    END LOOP;
END $$;



-- 5. FOR mostrar los numeros pares del 2 al 10

DO $$
DECLARE
    i INTEGER;
BEGIN
    FOR i IN 2..10 BY 2 LOOP
        RAISE NOTICE 'Par: %', i;
    END LOOP;
END $$;



-- 6. FOR contar hacia atras del 5 al 1

DO $$
DECLARE
    i INTEGER;
BEGIN
    FOR i IN REVERSE 1..5 LOOP
        RAISE NOTICE 'Cuenta regresiva: %', i;
    END LOOP;
END $$;



-- 7. IF + FOR mostrar si cada numero del 1 al 10 es par o impar

DO $$
DECLARE
    i INTEGER;
BEGIN
    FOR i IN 1..10 LOOP
        IF i % 2 = 0 THEN
            RAISE NOTICE '% es par', i;
        ELSE
            RAISE NOTICE '% es impar', i;
        END IF;
    END LOOP;
END $$;



-- 8. IF + FOR contar numeros mayores que 5 entre 1 y 10

DO $$
DECLARE
    i INTEGER;
    contador INTEGER := 0;
BEGIN
    FOR i IN 1..10 LOOP
        IF i > 5 THEN
            contador := contador + 1;
        END IF;
    END LOOP;
    RAISE NOTICE 'Hay % numeros mayores que 5', contador;
END $$;



-- 9. IF + FOR calcular la suma de numeros divisibles para 3

DO $$
DECLARE
    i INTEGER;
    suma INTEGER := 0;
BEGIN
    FOR i IN 1..15 LOOP
        IF i % 3 = 0 THEN
            suma := suma + i;
        END IF;
    END LOOP;
    RAISE NOTICE 'La suma de los multiplos de 3 entre 1 y 15 es %', suma;
END $$;



-- 10. IF + FOR encontrar el mayor numero de una lista

DO $$
DECLARE
    numeros INTEGER[] := ARRAY[8, 3, 21, 5, 14];
    i INTEGER;
    mayor INTEGER := numeros[1];
BEGIN
    FOR i IN 1..array_length(numeros, 1) LOOP
        IF numeros[i] > mayor THEN
            mayor := numeros[i];
        END IF;
    END LOOP;
    RAISE NOTICE 'El mayor numero es %', mayor;
END $$;



-- 11. WHILE mostrar los numeros del 1 al 5

DO $$
DECLARE
    contador INTEGER := 1;
BEGIN
    WHILE contador <= 5 LOOP
        RAISE NOTICE 'Numero: %', contador;
        contador := contador + 1;
    END LOOP;
END $$;



-- 12. WHILE sumar los numeros del 1 al 10

DO $$
DECLARE
    contador INTEGER := 1;
    suma INTEGER := 0;
BEGIN
    WHILE contador <= 10 LOOP
        suma := suma + contador;
        contador := contador + 1;
    END LOOP;
    RAISE NOTICE 'La suma es %', suma;
END $$;



-- 13. WHILE contar hacia atras desde 10 hasta 1

DO $$
DECLARE
    contador INTEGER := 10;
BEGIN
    WHILE contador >= 1 LOOP
        RAISE NOTICE '%', contador;
        contador := contador - 1;
    END LOOP;
END $$;



-- 14. WHILE calcular la tabla de multiplicar del 7

DO $$
DECLARE
    contador INTEGER := 1;
BEGIN
    WHILE contador <= 10 LOOP
        RAISE NOTICE '7 x % = %', contador, 7 * contador;
        contador := contador + 1;
    END LOOP;
END $$;



-- 15. WHILE duplicar un valor hasta que sea mayor que 100

DO $$
DECLARE
    valor INTEGER := 3;
    pasos INTEGER := 0;
BEGIN
    WHILE valor <= 100 LOOP
        valor := valor * 2;
        pasos := pasos + 1;
    END LOOP;
    RAISE NOTICE 'Se necesitaron % pasos; valor final: %', pasos, valor;
END $$;



-- 16. CASE clasificar un numero del 1 al 3

DO $$
DECLARE
    opcion INTEGER := 2;
    resultado TEXT;
BEGIN
    resultado := CASE opcion
        WHEN 1 THEN 'Opcion uno'
        WHEN 2 THEN 'Opcion dos'
        WHEN 3 THEN 'Opcion tres'
        ELSE 'Opcion no valida'
    END;
    RAISE NOTICE '%', resultado;
END $$;



-- 17. CASE convertir una nota en una categoria

DO $$
DECLARE
    nota NUMERIC := 8.5;
    categoria TEXT;
BEGIN
    CASE
        WHEN nota >= 9 THEN categoria := 'Excelente';
        WHEN nota >= 7 THEN categoria := 'Bueno';
        WHEN nota >= 5 THEN categoria := 'Regular';
        ELSE categoria := 'Insuficiente';
    END CASE;
    RAISE NOTICE 'Categoria: %', categoria;
END $$;



-- 18. CASE indicar el dia de la semana

DO $$
DECLARE
    dia INTEGER := 4;
    nombre_dia TEXT;
BEGIN
    nombre_dia := CASE dia
        WHEN 1 THEN 'Lunes'
        WHEN 2 THEN 'Martes'
        WHEN 3 THEN 'Miercoles'
        WHEN 4 THEN 'Jueves'
        WHEN 5 THEN 'Viernes'
        WHEN 6 THEN 'Sabado'
        WHEN 7 THEN 'Domingo'
        ELSE 'Dia no valido'
    END;
    RAISE NOTICE 'Dia: %', nombre_dia;
END $$;



-- 19. CASE determinar el tipo de descuento segun la compra

DO $$
DECLARE
    total_compra NUMERIC := 75;
    descuento NUMERIC;
BEGIN
    CASE
        WHEN total_compra >= 100 THEN descuento := 0.15;
        WHEN total_compra >= 50 THEN descuento := 0.10;
        WHEN total_compra >= 20 THEN descuento := 0.05;
        ELSE descuento := 0;
    END CASE;
    RAISE NOTICE 'Descuento: % por ciento', descuento * 100;
    RAISE NOTICE 'Total con descuento: %', total_compra * (1 - descuento);
END $$;



-- 20. CASE clasificar una temperatura

DO $$
DECLARE
    temperatura NUMERIC := 28;
    estado TEXT;
BEGIN
    CASE
        WHEN temperatura < 10 THEN estado := 'Frio';
        WHEN temperatura <= 25 THEN estado := 'Templado';
        ELSE estado := 'Caluroso';
    END CASE;
    RAISE NOTICE 'El clima esta: %', estado;
END $$;
