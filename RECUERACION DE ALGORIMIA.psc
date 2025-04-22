	Proceso SISEMA_DE_CALIFICACIONES_DE_UN_CURSO
		
		Definir NumeroEstudiantes, i, CodigMejorNota, CodigPeorNota Como Entero;
		Definir Nota, SumaNota, MejorNota, PeorNota Como Real;
		Definir Codigo, Aprobados, Reprobados Como Entero;
		
		                                                          // Variables
		Escribir "Ingrese la cantidad de estudiantes:";
		Leer NumeroEstudiantes;
		
		SumaNota <- 0;
		Aprobados <- 0;
		Reprobados <- 0;
		MejorNota <- -1;
		PeorNota <- 6;
		CodigMejorNota <- 0;
		CodigPeorNota <- 0;
		
		Para i <- 1 Hasta NumeroEstudiantes Con Paso 1 Hacer
			
			Escribir "Estudiante #", i;
			
			                                                       // Código válido
			Repetir
				Escribir "Ingrese el código del estudiante (mayor que 0):";
				Leer Codigo;
			Hasta Que Codigo > 0
			
			                                                       // Nota válida
			Repetir
				Escribir "Ingrese la nota del estudiante (0.0 a 5.0):";
				Leer Nota;
			Hasta Que Nota >= 0.0 Y Nota <= 5.0
			
			                                                     // Suma de notas
			SumaNota <- SumaNota + Nota;
			
			                                                      // Aprobados y reprobados
			Si Nota >= 3.0 Entonces
				Aprobados <- Aprobados + 1;
			Sino
				Reprobados <- Reprobados + 1;
			FinSi
			
			                                                     //Mejor nota
			Si Nota > MejorNota Entonces
				MejorNota <- Nota;
				CodigMejorNota <- Codigo;
			FinSi
			
			                                                      // eor nota
			Si Nota < PeorNota Entonces
				PeorNota <- Nota;
				CodigPeorNota <- Codigo;
			FinSi
			
		FinPara
		
																	// Resultados finales
		Si NumeroEstudiantes > 0 Entonces
			Escribir "Estudiantes aprobados: ", Aprobados;
			Escribir "Estudiantes reprobados: ", Reprobados;
			Escribir "Nota promedio global: ", SumaNota / NumeroEstudiantes;
			Escribir "Código del estudiante con mejor nota: ", CodigMejorNota;
			Escribir "Código del estudiante con peor nota: ", CodigPeorNota;
		Sino
			Escribir "No se ingresaron datos de estudiantes.";
		FinSi
		
FinProceso
