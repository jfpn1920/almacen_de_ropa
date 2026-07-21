Algoritmo almacen_de_ropa
	Definir opcion, totalPrendas Como Entero
	Definir i, j Como Entero
	Definir idBuscar Como Entero
	Definir siguienteID Como Entero
	Definir encontrado Como Logico
	Definir id Como Entero
	Definir prenda Como Caracter
	Definir categoria Como Caracter
	Definir talla Como Caracter
	Definir cantidad Como Entero
	Definir precio Como Real
	Definir color Como Caracter
	Definir estado Como Caracter
	Dimension id[100]
	Dimension prenda[100]
	Dimension categoria[100]
	Dimension talla[100]
	Dimension cantidad[100]
	Dimension precio[100]
	Dimension color[100]
	Dimension estado[100]
	totalPrendas <- 0
	siguienteID <- 1
	//------------------------------------//
	//--|menu_principal_almacen_de_ropa|--//
	//------------------------------------//
	Repetir
		Escribir "menu principal almacen de ropa"
		Escribir "1) registrar prenda"
		Escribir "2) editar prenda"
		Escribir "3) eliminar prenda"
		Escribir "4) buscar prenda"
		Escribir "5) listar prendas"
		Escribir "6) ver detalles de la prenda"
		Escribir "7) salir"
		Escribir "seleccione una opcion:"
		Leer opcion
		Segun opcion Hacer
			//----------------------//
			//--|registrar_prenda|--//
			//----------------------//
			1:
				Escribir "registrar prenda"
				id[totalPrendas + 1] <- siguienteID
				siguienteID <- siguienteID + 1
				Escribir "id asignado: ", id[totalPrendas + 1]
				Escribir "ingrese el nombre de la prenda:"
				Leer prenda[totalPrendas + 1]
				Escribir "ingrese la categoria:"
				Leer categoria[totalPrendas + 1]
				Escribir "ingrese la talla:"
				Leer talla[totalPrendas + 1]
				Escribir "ingrese la cantidad:"
				Leer cantidad[totalPrendas + 1]
				Escribir "ingrese el precio:"
				Leer precio[totalPrendas + 1]
				Escribir "ingrese el color:"
				Leer color[totalPrendas + 1]
				Escribir "ingrese el estado:"
				Leer estado[totalPrendas + 1]
				totalPrendas <- totalPrendas + 1
				Escribir "prenda registrada correctamente."
			//-------------------//
			//--|editar_prenda|--//
			//-------------------//
			2:
				Escribir "editar prenda"
				Si totalPrendas = 0 Entonces
					Escribir "no hay prendas registradas."
				SiNo
					Escribir "datos registrados a editar"
					Para i <- 1 Hasta totalPrendas Hacer
						Escribir id[i], " | ", prenda[i], " | ", categoria[i], " | ", talla[i], " | ", cantidad[i], " | ", precio[i], " | ", color[i], " | ", estado[i]
					FinPara
					Escribir "ingrese el id de la prenda:"
					Leer idBuscar
					encontrado <- Falso
					Para i <- 1 Hasta totalPrendas Hacer
						Si id[i] = idBuscar Entonces
							encontrado <- Verdadero
							Escribir "ingrese el nuevo nombre de la prenda:"
							Leer prenda[i]
							Escribir "ingrese la nueva categoria:"
							Leer categoria[i]
							Escribir "ingrese la nueva talla:"
							Leer talla[i]
							Escribir "ingrese la nueva cantidad:"
							Leer cantidad[i]
							Escribir "ingrese el nuevo precio:"
							Leer precio[i]
							Escribir "ingrese el nuevo color:"
							Leer color[i]
							Escribir "ingrese el nuevo estado:"
							Leer estado[i]
							Escribir "prenda editada correctamente."
						FinSi
					FinPara
					Si encontrado = Falso Entonces
						Escribir "no se encontró una prenda con ese id."
					FinSi
				FinSi
			//---------------------//
			//--|eliminar_prenda|--//
			//---------------------//
			3:
				Escribir "eliminar prenda"
				Si totalPrendas = 0 Entonces
					Escribir "no hay prendas registradas."
				SiNo
					Escribir "datos registrados a eliminar"
					Para i <- 1 Hasta totalPrendas Hacer
						Escribir id[i], " | ", prenda[i], " | ", categoria[i], " | ", talla[i], " | ", cantidad[i], " | ", precio[i], " | ", color[i], " | ", estado[i]
					FinPara
					Escribir "ingrese el id de la prenda:"
					Leer idBuscar
					encontrado <- Falso
					Para i <- 1 Hasta totalPrendas Hacer
						Si id[i] = idBuscar Entonces
							encontrado <- Verdadero
							Si i < totalPrendas Entonces
								Para j <- i Hasta totalPrendas - 1 Hacer
									id[j] <- id[j+1]
									prenda[j] <- prenda[j+1]
									categoria[j] <- categoria[j+1]
									talla[j] <- talla[j+1]
									cantidad[j] <- cantidad[j+1]
									precio[j] <- precio[j+1]
									color[j] <- color[j+1]
									estado[j] <- estado[j+1]
								FinPara
							FinSi
							totalPrendas <- totalPrendas - 1
							Escribir "prenda eliminada correctamente."
						FinSi
					FinPara
					Si encontrado = Falso Entonces
						Escribir "no se encontró una prenda con ese id."
					FinSi
				FinSi
			//-------------------//
			//--|buscar_prenda|--//
			//-------------------//
			4:
				Escribir "buscar prenda"
				Si totalPrendas = 0 Entonces
					Escribir "no hay prendas registradas."
				SiNo
					Escribir "ingrese el id de la prenda:"
					Leer idBuscar
					encontrado <- Falso
					Para i <- 1 Hasta totalPrendas Hacer
						Si id[i] = idBuscar Entonces
							encontrado <- Verdadero
							Escribir "datos encontrados"
							Escribir id[i], " | ", prenda[i], " | ", categoria[i], " | ", talla[i], " | ", cantidad[i], " | ", precio[i], " | ", color[i], " | ", estado[i]
						FinSi
					FinPara
					Si encontrado = Falso Entonces
						Escribir "no se encontró una prenda con ese id."
					FinSi
				FinSi
			//--------------------//
			//--|listar_prendas|--//
			//--------------------//
			5:
				Escribir "listar prendas"
				Si totalPrendas = 0 Entonces
					Escribir "no hay prendas registradas."
				SiNo
					Escribir "datos registrados"
					Para i <- 1 Hasta totalPrendas Hacer
						Escribir id[i], " | ", prenda[i], " | ", categoria[i], " | ", talla[i], " | ", cantidad[i], " | ", precio[i], " | ", color[i], " | ", estado[i]
					FinPara
				FinSi
			//-------------------------------//
			//--|ver_detalles_de_la_prenda|--//
			//-------------------------------//
			6:
				Escribir "ver detalles de la prenda"
				Si totalPrendas = 0 Entonces
					Escribir "no hay prendas registradas."
				SiNo
					Escribir "ingrese el id de la prenda:"
					Leer idBuscar
					encontrado <- Falso
					Para i <- 1 Hasta totalPrendas Hacer
						Si id[i] = idBuscar Entonces
							encontrado <- Verdadero
							Escribir "detalles de la prenda"
							Escribir "id: ", id[i]
							Escribir "prenda: ", prenda[i]
							Escribir "categoria: ", categoria[i]
							Escribir "talla: ", talla[i]
							Escribir "cantidad: ", cantidad[i]
							Escribir "precio: ", precio[i]
							Escribir "color: ", color[i]
							Escribir "estado: ", estado[i]
						FinSi
					FinPara
					Si encontrado = Falso Entonces
						Escribir "no se encontró una prenda con ese id."
					FinSi
				FinSi
			//------------------------------//
			//--|salir_del_menu_principal|--//
			//------------------------------//
			7:
				Escribir "gracias por utilizar el almacen de ropa."
			De Otro Modo:
				Escribir "opción no válida."
		FinSegun
	Hasta Que opcion = 7
FinAlgoritmo