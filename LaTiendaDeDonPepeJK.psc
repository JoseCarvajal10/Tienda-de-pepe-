
Funcion ResultadoStock <- VerStock  ( stock )
	Definir ResultadoStock Como Entero;
	Escribir "El stock es de ", stock;
	ResultadoStock <- stock; 
Fin Funcion

Funcion ResultadoEntrada <- RegistrarEntrada ( stock )
	definir ResultadoEntrada, Entrada Como Entero;
	Escribir "Con cuantas unidades deseas abastecer el inventario";
	leer Entrada;
	Si Entrada <= 0 Entonces
		Escribir "Opcion invalida"; 
		ResultadoEntrada <- stock;
	SiNo
		Entrada <- stock + Entrada;
		Escribir "Entrada de mercancia registrada es: ", Entrada;
		ResultadoEntrada <- Entrada;
	FinSi
Fin Funcion

Funcion ResultadoSalida <- RegistrarSalida ( stock )
	Definir ResultadoSalida, ventas Como Entero; 
	Escribir "Registra las unidades de venta";
	leer ventas;
	
	Si ventas <=0 Entonces
		escribir "No es una venta valida";
		
	SiNo
		Si (stock-ventas) <= 5 Entonces
			Escribir "Alerta: Stock critico"; 
		SiNo
		
			si ventas > stock Entonces
				Escribir "Las ventas no deben ser mayores al stock"; 
			SiNo
				stock <- stock - ventas;
				Escribir "Venta de mercancia registrada";
				Escribir "El stock actual es de ", stock; 
			FinSi
		FinSi
	FinSi

	ResultadoSalida <- stock; 
Fin Funcion

Proceso LaTiendaDeDonPepe
	Definir stock, opcion, Entrada, ventas Como Entero;
	stock <- 50; 
    Repetir 
		Limpiar Pantalla;
		Escribir " Menu "; 
		Escribir " 1. Ver stock actual";
		Escribir " 2. Registrar entrada";
		Escribir " 3. Registrar salida";
	    Escribir " 4. Salir";
		
		Escribir "Elije una opcion (1-4)";
		Leer opcion; 
		
		
		
		Segun opcion Hacer
			
			1: 
				stock <- VerStock (stock);
		    2: 
				stock <- RegistrarEntrada (stock);
				
			3:
				stock <- RegistrarSalida (stock);
			
			4:
				Escribir "Gracias vuelva pronto..."; 
				
			De Otro Modo:
				Escribir "opcion no valida";
			
		FinSegun
		Escribir "presione enter para continuar";
		Esperar Tecla;
	  
		
	Hasta Que opcion = 4
FinProceso
