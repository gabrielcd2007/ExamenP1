//Gabriel Cruz Durán - Ing. Animación Digital
//00592533
Algoritmo Exam_Mesajeria
	Definir cargoA,  costo, tarifa, kg Como Real;
	Definir Respuesta Como Caracter;
	Repetir
		tarifa <- 150;
		cargoA <- 5.5;
		costo <- 0;
		Escribir "¡Bienvenido a tu paquetería de confianza!";
		Escribir "A continuación le proporcionaremos las capacidades de nuestro servicio:";
		Escribir "* El costo por el servicio dependerá del peso del paquete.";
		Escribir "* El máximo de capacidad de un paquete es de : 10kg.";
		Escribir "* Si el peso del paquete excede los 3kgm se le agregara un cargo adicional del 12% por el combustible";
		Escribir "";
		Escribir Sin Saltar "Por favor proporcione el peso del paquete que se desea enviar: ";
		Leer kg;
		costo <- kg * tarifa;
		Si kg > 10 Entonces
			Escribir "Hay un problema, la empresa no transporta paquetes de más de 10kg.";
			Escribir "No es posible transportar su paquete.";
		SiNo
			Si kg > 3 Entonces
				cargoA <- 12;
				cargoA <- costo * cargoA / 100;
				Escribir "El peso pasa los 3kg, por lo tanto el costo adicional es del 12%";
			SiNo
				cargoA <- costo * cargoA / 100;
				Escribir "El peso no pasa los 3kg, el costo adicional es el 5.5%";
			FinSi
			Escribir "";
			Escribir "";
			Escribir "De acuerdo a los datos proporcionados, el costo sería el siguiente:";
			Escribir "";
			Escribir "Peso del paquete en kg : ", kg;
			Escribir "Costo del servicio : ", costo;
			Escribir "Cargo por combustible : ", cargoA;
			Escribir "Total a pagar : ", costo + cargoA, " pesos";
		FinSi
		Escribir "";
		Escribir "¿Desea realizar otro cálculo? [S/N]";
		Leer Respuesta;
	Hasta Que Respuesta == Mayusculas("n");
	Escribir "¡Gracias por confiar en nuestra mensajería, ten un lindo día!";
FinAlgoritmo
