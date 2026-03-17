{3. Realizar un programa que presente un menú con opciones para:
a. Crear un archivo de registros no ordenados de empleados y completarlo con
datos ingresados desde teclado. De cada empleado se registra: número de
empleado, apellido, nombre, edad y DNI. Algunos empleados se ingresan con
DNI 00. La carga finaliza cuando se ingresa el String ‘fin’ como apellido.

b. Abrir el archivo anteriormente generado y
i. Listar en pantalla los datos de empleados que tengan un nombre o apellido
determinado, el cual se proporciona desde el teclado.
ii. Listar en pantalla los empleados de a uno por línea.
iii. Listar en pantalla los empleados mayores de 70 años, próximos a jubilarse.
NOTA: El nombre del archivo a crear o utilizar debe ser proporcionado por el usuario.}

program EJ3P1;
type 
	empleado = record
		num:integer;
		apellido:string;
		nombre:string;
		edad:integer;
		dni:integer;
	end;
	
	archivo_empleados = file of empleado;
procedure listarEmpleadosBuscado(var emp:archivo_empleados; nombre:string);
var
	e:empleado;
begin
	while not eof(emp)do
		begin
			read(emp,e);
			if(e.nombre=nombre)then
				begin
					writeln('---------');
					writeln('Se encontro el empleado');
					writeln('Informacion:');
					writeln('Nombre: ',e.nombre);
					writeln('Apellido: ',e.apellido);
					writeln('Edad: ',e.edad);
					writeln('Dni: ',e.dni);
					writeln('Numero de empleado: ',e.num);
					writeln('---------');
				end;
		end;
end;

procedure listarEmpleados(var emp:archivo_empleados);
var
	e:empleado;
begin
	while not eof(emp)do
		begin
			read(emp,e);
			writeln('---------');
			writeln('Informacion:');
			writeln('Nombre: ',e.nombre);
			writeln('Apellido: ',e.apellido);
			writeln('Edad: ',e.edad);
			writeln('Dni: ',e.dni);
			writeln('Numero de empleado: ',e.num);
			writeln('---------');
		end;
end;

procedure listarEmpleadosMayores(var emp:archivo_empleados);
var
	e:empleado;
begin
	while not eof(emp)do
		begin
			read(emp,e);
			if(e.edad > 70)then
				begin
					writeln('---------');
					writeln('Se encontro el empleado proximo a jubilarse');
					writeln('Informacion:');
					writeln('Nombre: ',e.nombre);
					writeln('Apellido: ',e.apellido);
					writeln('Edad: ',e.edad);
					writeln('Dni: ',e.dni);
					writeln('Numero de empleado: ',e.num);
					writeln('---------');
				end;
		end;
end;

var 
	nombre_fisico:string;
	empleados:archivo_empleados;
	e:empleado;
	nombre:string;
	op:integer;
	opL:char;
begin
	writeln('Opcion A: Crear archivo');
	writeln('Opcion B: Abrir archivo');
	readln(opL);
	
	case opL of 
		'A': begin
				writeln('Ingrese nombre del archivo');
				readln(nombre_fisico);
				assign(empleados,nombre_fisico);
				rewrite(empleados);
				writeln('Ingrese apellido del empleado');
				readln(e.apellido);
				while(e.apellido <> 'fin')do
					begin
						writeln('Ingrese nombre del empleado');
						readln(e.nombre);
						writeln('Ingrese numero de empleado');
						readln(e.num);
						writeln('Ingrese edad del empleado');
						readln(e.edad);
						writeln('Ingrese dni del empleado');
						readln(e.dni);
						write(empleados,e);
						writeln('Ingrese apellido del empleado');
						readln(e.apellido);
					end;
				close(empleados);
			  end;
			  
		'B':begin
				writeln('Ingrese nombre del archivo');
				readln(nombre_fisico);
				assign(empleados,nombre_fisico);
				writeln('Opcion 1: Buscar empleado');
				writeln('Opcion 2: Imprimir lista empleados');
				writeln('Opcion 3: Imprimir empleados mayores');
				readln(op);
				case op of 
					1:begin
							writeln('Ingrese nombre del empleado a buscar');
							readln(nombre);
							reset(empleados);
							listarEmpleadosBuscado(empleados,nombre);
						end;
					2:begin
							reset(empleados);
							listarEmpleados(empleados);
						end;
					3:begin
							reset(empleados);
							listarEmpleadosMayores(empleados);
						end;
			end;
		  close(empleados);
	end;
end;
end.
