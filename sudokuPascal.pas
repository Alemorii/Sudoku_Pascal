program Sudoku01;

uses crt;

const
  N = 9; // Tamaño del tablero

type
  TSudoku = array[1..N, 1..N] of integer;

var
  tablero: TSudoku;
  fila, columna, valor: integer;

procedure Inicializar(var tablero: TSudoku);
var
  i, j: integer;
begin
  // Inicializamos todas las celdas en 0
  for i := 1 to N do
    for j := 1 to N do
      tablero[i, j] := 0;

  // Ahora cargamos los valores para el Sudoku
  tablero[1, 1] := 5; tablero[1, 2] := 3; tablero[1, 5] := 7;
  tablero[2, 1] := 6; tablero[2, 4] := 1; tablero[2, 5] := 9; tablero[2, 6] := 5;
  tablero[3, 2] := 9; tablero[3, 3] := 8; tablero[3, 8] := 6;

  tablero[4, 1] := 8; tablero[4, 5] := 6; tablero[4, 9] := 3;
  tablero[5, 1] := 4; tablero[5, 4] := 8; tablero[5, 6] := 3; tablero[5, 9] := 1;
  tablero[6, 1] := 7; tablero[6, 5] := 2; tablero[6, 9] := 6;

  tablero[7, 2] := 6; tablero[7, 7] := 2; tablero[7, 8] := 8;
  tablero[8, 4] := 4; tablero[8, 5] := 1; tablero[8, 6] := 9; tablero[8, 9] := 5;
  tablero[9, 5] := 8; tablero[9, 8] := 7; tablero[9, 9] := 9;
end;


procedure Imprimir(tablero: TSudoku);
var
  i, j: integer;
begin
  writeln('-------------------------');
  for i := 1 to N do
  begin
    for j := 1 to N do
    begin
      if tablero[i, j] = 0 then
        write('. ')
      else
        write(tablero[i, j], ' ');

      if (j mod 3 = 0) and (j <> N) then
        write('| ');// Añade una línea vertical después de cada 3x3
    end;
    writeln;
    if (i mod 3 = 0) and (i <> N) then
      writeln('-------------------------');// Añade una línea horizontal después de cada 3 filas
  end;
end;

function EsValido(tablero: TSudoku; fila, columna, valor: integer): boolean;
var
  i, j, startFila, startColumna: integer;
begin
  EsValido := true;

  // Verificar fila
  for i := 1 to N do
    if tablero[fila, i] = valor then
      exit(false);

  // Verificar columna
  for i := 1 to N do
    if tablero[i, columna] = valor then
      exit(false);

  // Verificar subcuadro de 3x3
  startFila := ((fila - 1) div 3) * 3 + 1;
  startColumna := ((columna - 1) div 3) * 3 + 1;

  for i := startFila to startFila + 2 do
    for j := startColumna to startColumna + 2 do
      if tablero[i, j] = valor then
        exit(false);
end;

begin
  clrscr; // Limpia pantalla
  Inicializar(tablero);

  repeat
    clrscr;
    writeln('Sudoku:');
    Imprimir(tablero);

    writeln;
    write('Ingresa fila (1-9) o 0 para salir: '); readln(fila);
    if fila = 0 then break;

    write('Ingresa columna (1-9): '); readln(columna);
    write('Ingresa valor (1-9): '); readln(valor);

    if (fila in [1..9]) and (columna in [1..9]) and (valor in [1..9]) then
    begin
      if tablero[fila, columna] = 0 then // Solo permite modificar celdas vacías
      begin
        if EsValido(tablero, fila, columna, valor) then
          tablero[fila, columna] := valor
        else
          writeln('Movimiento no valido!');
      end
      else
        writeln('No puedes modificar una celda predefinida!');
    end
    else
      writeln('Entrada invalida!');

    delay(700);
  until false;
end.
