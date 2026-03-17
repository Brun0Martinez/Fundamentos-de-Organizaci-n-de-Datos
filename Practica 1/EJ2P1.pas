{2. Realizar un algoritmo, que utilizando el archivo de números enteros no ordenados
creado en el ejercicio 1, informe por pantalla cantidad de números menores a 1500 y el
promedio de los números ingresados. El nombre del archivo a procesar debe ser
proporcionado por el usuario una única vez. Además, el algoritmo deberá listar el
contenido del archivo en pantalla.}

program EJ2P1;
var 
	suma,cantMenores,cant,num:integer;
	prom:real;
	archivo:file of integer;
	nombre_fisico:string;
begin
	cant:=0;
	suma:=0;
	cantMenores:=0;
	prom:=0;
	writeln('Ingrese nombre del archivo');
	readln(nombre_fisico);
	assign(archivo,nombre_fisico);
	reset(archivo);
	while not eof (archivo)do
		begin
			read(archivo,num);
			if(num < 1500)then
				cantMenores:=cantMenores+1;
			cant:=cant+1;
			suma:=num+suma;
			writeln(num);
		end;
	prom:=suma/cant;
	writeln('Promedio de los numeros ingresados: ',prom:1:2);
	writeln('Cantidad de numeros menores a 1500: ',cantMenores);
	close(archivo);
end.
