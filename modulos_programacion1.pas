{===== EJEMPLOS/AYUDA MEMORIA, FIJARSE ANTES DE COPIAR Y PEGAR ===============}
{===== DECLARAR LOS TIPOS SEGUN CORRESPONDA ==================================}


{=============================== VECTOR =======================================}

{=== CORTE CONTROL ===}

{(...)}
 leerProducto(prod);
 while (prod.codigo<>-1) do begin
    totalst:=0;
    aux:=prod.marca;
    while (prod.codigo<>-1) and (aux=prod.marca) do begin
      totalst:= totalst+prod.stock;
      if (prod.stock=0) then writeln (prod.nombre);
      if (digitos5(prod.codigo)) then writeln (prod.nombre);
      if (prod.precio>40) then c40:= c40+1;
      leerProducto(prod)
    end;
    writeln ('El total stock marca ', aux, ' es: ', totalst);
 end;

{=== CARGA DE DATOS ===}

{(...)}
   vD.dimL := 0;
   read (dato);
   while (dato <> 99)  and ( vD.dimL < dimF ) do begin //en caso de agregar al final no hace falta evaluar dato<>...
          vD.dimL := vD.dimL + 1;
 		 vD.v [vD.dimL] := dato;
          read(dato);
   end;
 End;

{=== INSERTAR EN UNA POS DETERMINADA ===}

Procedure INSERTARPOS (var vD:vector_dimL; elemento:integer; pos:integer; var exito:boolean);
var i: integer;
Begin
	exito:= false;
    if (vD.dimL < dimF) and ((pos>=1) and (pos<= vD.dimL))then begin
        exito:= true;
        for  i:= vD.dimL downto pos do
           vD.v [ i + 1 ] := vD.v [ i ] ;
        vD.v [pos] := elemento;
        vD.dimL := vD.dimL + 1;
      end;
 end;

{=== BORRAR EN UNA POS DETERMINADA ===}

Procedure BorrarPos (var vD:vector_dimL; pos:integer; var exito:boolean);
var i: integer;
begin
	exito := false;
    if (pos >=1 and pos <= vD.dimL) then begin
         exito := true;
         for i:= pos + 1  to   vD.dimL  do
            vD.v [ i - 1 ]  :=  vD.v [ i ] ;
         vD.dimL := vD.dimL - 1 ;
       end;
 end;

{=== BUSCAR ELEMENTO ===}

Function BuscarPosElem (vD: vector_dimL; x:integer): integer;
var pos: integer;
Begin
	pos:=1;
	while (pos <= vD.dimL) and (vD.v[pos] <> x) do  {en caso de estar ordenado de menor a mayor cambiar <> por <}
		pos:=pos+1;
	if (pos <= vd.dimL) and (vD.v[pos] = x) then
       BuscarPosElem:= pos
	else
       BuscarPosElem:= 0;
end;

{Modulo necesario si se quiere borrar un elemento determinado o insertar un
elemento en un vector ordenado, donde se requiere primero ubicar la posicion
del elemento a tratar. Para estos casos el modulo deberia retornar pos}

{=== BUSQUEDA DICOTOMICA ===}

Procedure  BusquedaBin ( var vD:vector_dimL; var j:Indice; x:integer) ;
Var pri, ult, medio:integer;
Begin
     j :=0;
     pri:= 1;
     ult:= vD.dimL;
     medio:= (pri + ult) div 2;
     While (pri <= ult) and (x <> vD.v[medio]) do begin
     	If (x < vD.v[medio]) then
           ult:= medio - 1
 		else
           pri:= medio+1 ;
 		medio := ( pri + ult ) div 2 ;
 	end ;
 	If (pri <= ult) then
       j:= medio
 	else
       j:= 0;
End;

{=== ORDENAR VECTOR ===}

Procedure Ordenar_intercambio_centinela ( var vD: vector_dimL );
var i, j: indice; aux: tipoElem; huboCambio: boolean;
begin
	i:= vD.dimL;
    repeat
    	huboCambio:= false;
        for j := 1 to i-1 do
 	if (vD.v[ j ] > vD.v[ j+1 ] ) then begin
      		aux := vD.v[ j ];
         	 	vD.v[ j ] := vD.v[ j+1 ];
    		vD.v[ j+1 ] := aux;
      		huboCambio := True;
	end;
        i := i - 1;
    until ( (i < 2) or (HuboCambio = false));
end;

{================================ LISTA =======================================}

{=== BUSQUEDA ===}

function buscar (pri: lista; x:cadena50): boolean;
Var encontre: boolean;
begin
	encontre:= false;
    while (pri <> NIL) and (not encontre) do
 	if (x = pri^.datos.nom)then
 		encontre:= true
 	else
    		pri:= pri^.sig;
 	buscar:= encontre
End;

{=== INSERTAR ADELANTE ===}

procedure Agregar_adelante (var l:lista; x:integer);
var nue:lista;
begin
    new(nue);
    nue^.dato:= x;
    nue^.sig:= l;
    l:= nue;
end;

{=== INSERTAR ORDENADO ===}
Procedure Insertar_Ordenado (var pri: lista; per: persona);
var ant, nue, act: lista;
begin
	new (nue);
 	nue^.datos := per;
 	act:= pri;
 	ant:= pri;
 	while (act<>NIL) and (act^.datos.nombre < per.nombre) do begin
         ant := act;
         act := act^.sig ;
     end;
     if(ant = act)then
     	pri:= nue
     else
     	ant^.sig:= nue;
     nue^.sig:= act;
end;

{=== INSERTAR AL FINAL ===}

{DECLARACION TYPE}

lista=^nodo;
nodo= record
	datos: persona;
    sig: lista;
end;

lista_pri_ult = record
             pri: lista;
             ult: lista;
            end;

//MODULO

procedure Agregar_al_final (var lpu: lista_pri_ult; per: persona);
var nue:lista;
begin
	new(nue);
	nue^.datos:= per;
	nue^.sig:= NIL;
	if(lpu.pri = Nil)then
        lpu.pri:= nue
    else
		lpu.ult^.sig := nue;
    lpu.ult:=nue;
end;


{=== BORRAR ELEMENTO ===}

Procedure BorrarElemento (var pri:lista; nom:cadena50; var exito: boolean);
var ant, act: lista;
begin
	exito:= false;
	act:= pri;
	while(act <> NIL) and (act^.datos.nom <> nom) do begin
        ant:= act;
    	act:= act^.sig;
    end;
    if(act <> NIL)then begin
    	exito:= true;
  	if (act = pri) then
    		pri:= act^.sig
  	else
		ant^.sig:= act^.sig;
    	dispose (act);
    end;
end;

{=== MERGE ===}

const fin=9999;

{(...)}

Procedure merge (L1,L2: lista; var L3:lista); //L1 y L2 en orden ascendente

	Procedure minimo(var L1:lista; var L2: lista; var min:integer);
	Begin
		if(L1 = nil) and (L2 = nil) then  //las 2 listas estan vacias
            min:= fin
		else {alguno no es nil}
			if (L1 <> nil) and (L2 <> nil) then   //las 2 listas tienen elementos
				if (L1^.datos <= L2^.datos) then begin
                    min:= L1^.datos;
                    L1:= L1^.sig;
                end
				else begin
                   min:= L2^.datos;
                   L2:= L2^.sig;
                end;
			else
                if (L1 <> nil) and (L2 = nil) then begin //solo L1 tiene elementos
                	min:= L1^.datos;
                	L1:= L1^.sig;
                end
				else begin
                    min:= L2^.datos; //solo L2 tiene elementos
               	 L2:= L2^.sig;
                end;

	end;

Var min: integer;
Begin
	minimo(L1,L2,min);
	while (min <> fin) do begin
		Agregar_al_final(L3,min);
		minimo (L1,L2,min);
	end;
End;

{============================== LISTA DOBLE ===================================}

{=== INSERTAR ADELANTE ===}

procedure AgregarAdelante(var lista: ListaDoble; valor: TipoDato);
var  nuevo: PtrNodo;
begin
	New(nuevo);
	nuevo^.dato:= valor;
	nuevo^.ant:= nil;
	nuevo^.sig:= nil;
	if (lista.primero = nil) then begin
        Lista.primero:= nuevo;
    	lista.ultimo:= nuevo;
    end
	else begin
        nuevo^.sig := lista.primero;
    	lista.primero^.ant := nuevo;
    	lista.primero := nuevo;
    end;
end;

{=== INSERTAR AL FINAL ===}

procedure AgregarAlFinal(var Lista: ListaDoble; valor: TipoDato);
var nuevo: PtrNodo;
begin
	New(nuevo);
	nuevo^.dato:= valor;
	nuevo^.sig:= nil;
	nuevo^.ant:= nil;
	if (Lista.primero = nil) then begin
		Lista.primero:= nuevo;
		Lista.ultimo:= nuevo;
	end
	else begin
		Lista.ultimo^.sig:= nuevo;
		nuevo^.ant:= Lista.ultimo;
		Lista.ultimo:= nuevo;
	end;
end;

{=== INSERTAR ORDENADO ===}

procedure InsertarOrdenado(var Lista: ListaDoble; valor: TipoDato);
var nuevo, actual, anterior: PtrNodo;
begin
    New(nuevo); // Crear un nuevo nodo
    nuevo^.dato:= valor;  nuevo^.ant:= nil;  nuevo^.sig:= nil;
    if (Lista.primero = nil) then begin // caso de una lista vacía
        Lista.primero := nuevo;
        Lista.ultimo := nuevo;
    end
    else begin // buscar posición para insertar
        actual:= Lista.primero;
        anterior:= nil;
        while (actual <> nil) and (actual^.dato < valor) do begin
            anterior := actual;
            actual := actual^.sig;
        end;
        if (anterior = Nil) then begin // Insertar al principio
            nuevo^.sig := Lista.primero;
            Lista.primero^.ant := nuevo;
            Lista.primero := nuevo;
        end
        else begin // Insertar en medio o al final
            nuevo^.ant := anterior; nuevo^.sig := actual;  anterior^.sig := nuevo;
          if (actual <> nil) then // diferencia de actualización si es medio o final
                actual^.ant := nuevo
          else
                Lista.ultimo := nuevo;
        end;
    end;
end;

{=== ELIMINAR ===}

procedure EliminarPorValor(var Lista: ListaDoble; valor: TipoDato);
Var   actual: PtrNodo;
begin
	actual:= Lista.primero;
	while (actual <> nil) and (actual^.dato <> valor) do
		actual:= actual^.sig;
	// si encontró elemento => actualiza enganches en nodos y lista
	if (actual <> nil) then begin

		if (actual^.ant <> nil) then // existe nodo anterior => enganche
			actual^.ant^.sig:= actual^.sig;

		if (actual^.sig <> nil) then
			actual^.sig^.ant:= actual^.ant;

		if (lista.primero = actual) then
			lista.primero:= actual^.sig;

		if (lista.ultimo = actual) then
			lista.ultimo:= actual^.ant;

		Dispose(actual);
	end;
end;

{==============================================================================}

//PASOS EN LA RESOLUCION

{Interrogantes
1) Estructura de datos
   a) ¿Tiene algún orden?
   b) ¿Es eficiente mi decisión? Memoria/tiempo

2) ¿Qué hacer?
   a) ¿Cómo es el ingreso de datos?
   b) ¿Cómo se generan los datos?

3) ¿Hay recorridos?
   a) ¿Dependen del orden o no?
   b) ¿Se ve afectada la salida por la forma del recorrido?

4) Módulos
   a) ¿Qué funcionalidades principales se diferencian?

5) Programa
   a) Variables y secuencia }


