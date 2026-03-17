{1. Realizar un algoritmo que cree un archivo de números enteros no ordenados y permita
incorporar datos al archivo. Los números son ingresados desde teclado. La carga finaliza
cuando se ingresa el número 30000, que no debe incorporarse al archivo. El nombre del
archivo debe ser proporcionado por el usuario desde teclado. }
program EJ1P1;
type 
	archivos_enteros = file of integer;
var
	nombre_fisico:string[12];
	enteros: archivos_enteros;
	numero:integer;
begin
	writeln('Ingrese nombre del archivo');
	readln(nombre_fisico);
	assign(enteros,nombre_fisico);
    rewrite(enteros);
    writeln('Ingrese un numero');
    readln(numero);
    while(numero<>30000)do
		begin
			write(enteros,numero);
			readln(numero);
		end;
	close(enteros);
end.
