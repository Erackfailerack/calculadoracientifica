#!/bin/bash

PI="4*a(1)"

while true
do
    clear

    echo "=========================================="
    echo "          CALCULADORA CIENTÍFICA"
    echo "=========================================="
    echo " 1. Suma"
    echo " 2. Resta"
    echo " 3. Multiplicación"
    echo " 4. División"
    echo " 5. Potencia"
    echo " 6. Raíz cuadrada"
    echo " 7. Seno"
    echo " 8. Coseno"
    echo " 9. Tangente"
    echo "10. Logaritmo natural (ln)"
    echo "11. Logaritmo base 10"
    echo "12. Factorial"
    echo "13. Pi (π)"
    echo "14. Número e"
    echo " 0. Salir"
    echo "=========================================="

    read -p "Seleccione una opción: " opcion

    case $opcion in

        1)
            read -p "Primer número: " a
            read -p "Segundo número: " b
            echo "Resultado: $(echo "scale=10; $a + $b" | bc -l)"
            ;;

        2)
            read -p "Primer número: " a
            read -p "Segundo número: " b
            echo "Resultado: $(echo "scale=10; $a - $b" | bc -l)"
            ;;

        3)
            read -p "Primer número: " a
            read -p "Segundo número: " b
            echo "Resultado: $(echo "scale=10; $a * $b" | bc -l)"
            ;;

        4)
            read -p "Dividendo: " a
            read -p "Divisor: " b

            if [ "$b" = "0" ] || [ "$b" = "0.0" ]; then
                echo "ERROR: No se puede dividir entre cero."
            else
                echo "Resultado: $(echo "scale=10; $a / $b" | bc -l)"
            fi
            ;;

        5)
            read -p "Base: " a
            read -p "Exponente: " b

            echo "Resultado: $(echo "scale=10; $a ^ $b" | bc -l)"
            ;;

        6)
            read -p "Número: " a

            if [[ "$a" == -* ]]; then
                echo "ERROR: No existe raíz real de un número negativo."
            else
                echo "Resultado: $(echo "scale=10; sqrt($a)" | bc -l)"
            fi
            ;;

        7)
            read -p "Ángulo: " angulo
            read -p "¿Está en grados o radianes? (g/r): " modo

            if [ "$modo" = "g" ]; then
                rad=$(echo "scale=20; $angulo * ($PI) / 180" | bc -l)
            else
                rad=$angulo
            fi

            echo "Resultado: $(echo "scale=10; s($rad)" | bc -l)"
            ;;

        8)
            read -p "Ángulo: " angulo
            read -p "¿Está en grados o radianes? (g/r): " modo

            if [ "$modo" = "g" ]; then
                rad=$(echo "scale=20; $angulo * ($PI) / 180" | bc -l)
            else
                rad=$angulo
            fi

            echo "Resultado: $(echo "scale=10; c($rad)" | bc -l)"
            ;;

        9)
            read -p "Ángulo: " angulo
            read -p "¿Está en grados o radianes? (g/r): " modo

            if [ "$modo" = "g" ]; then
                rad=$(echo "scale=20; $angulo * ($PI) / 180" | bc -l)
            else
                rad=$angulo
            fi

            coseno=$(echo "scale=20; c($rad)" | bc -l)

            if [ "$coseno" = "0" ]; then
                echo "ERROR: La tangente no está definida para este ángulo."
            else
                echo "Resultado: $(echo "scale=10; s($rad)/c($rad)" | bc -l)"
            fi
            ;;

        10)
            read -p "Número: " a

            if [[ "$a" == -* ]] || [ "$a" = "0" ]; then
                echo "ERROR: ln solo acepta números mayores que cero."
            else
                echo "Resultado: $(echo "scale=10; l($a)" | bc -l)"
            fi
            ;;

        11)
            read -p "Número: " a

            if [[ "$a" == -* ]] || [ "$a" = "0" ]; then
                echo "ERROR: log solo acepta números mayores que cero."
            else
                echo "Resultado: $(echo "scale=10; l($a)/l(10)" | bc -l)"
            fi
            ;;

        12)
            read -p "Número entero: " n

            if [[ "$n" == -* ]]; then
                echo "ERROR: El factorial no acepta números negativos."
            elif [[ "$n" == *.* ]]; then
                echo "ERROR: El factorial requiere un número entero."
            else
                resultado=1

                for ((i=1; i<=n; i++))
                do
                    resultado=$((resultado * i))
                done

                echo "Resultado: $resultado"
            fi
            ;;

        13)
            echo "π = $(echo "scale=15; $PI" | bc -l)"
            ;;

        14)
            echo "e = $(echo "scale=15; e(1)" | bc -l)"
            ;;

        0)
            echo "=========================================="
            echo "        Gracias por usar la calculadora"
            echo "=========================================="
            exit 0
            ;;

        *)
            echo "ERROR: Opción no válida."
            ;;
    esac

    echo
    read -p "Presione ENTER para continuar..."
done
