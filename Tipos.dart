// Método de inicio de la aplicación
import 'dart:io';

void main() {
  mostrarMenu();
}

void mostrarMenu(){
  int opcion = -1;
  while(opcion != 0){
    print("*******");
    print("Menu principal");
    print("*******");
    print("1 => Tipos de datos");
    print("2 => Ejemplo de tipos de datos(Notas)");
    print("3 => Listas");
    print("0 => Salir");
    stdout.write("Seleccione una opción: ");
    opcion = int.parse(stdin.readLineSync().toString());
    switch (opcion) {
      case 1:
        tiposDato();
        break;
      case 2:
        ejemploTiposDato();
        break;
      case 3:
        listas();
        break;
      case 0:
        print("Cerrando la aplicación");
        break;
      default:
        print("Opción no válida");
    }
  }
}

void tiposDato() {
  print("Trabajando con los tipos de dato");
  String nombreAlumno; //Declaración explícita
  print("Registro de notas");
  print("*******");
  stdout.write("Ingrese el nombre del alumnmo: ");
  nombreAlumno = stdin.readLineSync().toString();
  stdout.write("Ingrese el promedio general");
  var promedioGeneral = double.parse(stdin.readLineSync().toString()); //Declaración implícita

  print("--------------");
  print("Alumno: " + nombreAlumno);
  print("Promedio: " + promedioGeneral.toString());
}

void ejemploTiposDato() {
  print("Registro de notas");
  print("*******");
  String nombreAlumno, condicionDelAlumno;
  double evaluacion1, evaluacion2, examenParcial, examenFinal, promedioFinal;
  print("Ingreso de datos");
  print("----------------");
  escribirEnConsola("Ingrese el nombre del alumno: ");
  nombreAlumno = leerDatoDeConsola();
  escribirEnConsola("Ingrese la nota de la evaluacion 1: ");
  evaluacion1 = double.parse(leerDatoDeConsola());
  escribirEnConsola("Ingrese la nota de la evaluacion 2: ");
  evaluacion2 = double.parse(leerDatoDeConsola());
  escribirEnConsola("Ingrese la nota del examen parcial: ");
  examenParcial = double.parse(leerDatoDeConsola());
  escribirEnConsola("Ingrese la nota del examen final: ");
  examenFinal = double.parse(leerDatoDeConsola());
  //Cálculos
  promedioFinal = (evaluacion1 + evaluacion2 + examenParcial + examenFinal) / 4;
  if(promedioFinal < 13) condicionDelAlumno = "Requiere reforzamiento";
  else if(promedioFinal < 16) condicionDelAlumno = "Regular";
  else if(promedioFinal < 18) condicionDelAlumno = "Bueno";
  else condicionDelAlumno = "Excelente";
  print("Resultados");
  print("----------------");
  print("Nombre del alumno: ${nombreAlumno}");
  print("Evaluación 1: ${evaluacion1}");
  print("Evalución 2: ${evaluacion2}");
  print("Examen Parcial: ${examenParcial}");
  print("Examen Final: ${examenFinal}");
  print("Promedio Final: ${promedioFinal}");
  print("----------------");
  print("Condición del alumno: ${condicionDelAlumno}");
}

void escribirEnConsola(String mensaje) {
  stdout.write(mensaje);
}

String leerDatoDeConsola() {
  String datoIngresado = stdin.readLineSync().toString();
  return datoIngresado;
}

void listas() {
  print("Trabajando con listas");
  print("*******");
}
