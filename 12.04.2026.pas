program crt;
type
  y = array[1..100] of longint;
function resultat(var x : longint; a : y; z : longint) : longint;
var
  i, shet : longint;  
begin
  shet := 0;
  
  for i := 1 to z do
  begin
    if x > y[i] then x := y[i];
  end;
  
  for i := 1 to z do
  begin
    if x = a[i] then shet := shet + 1;    
  end;
  
  resultat := shet;
end;

var
  a : y;
  n, i, b, res : longint;
begin
  res := 0;
  b := 1000000;
  readln(n);
  
  for i := 1 to n do
  begin
    read(a[i]);
  end;
  
  res := resultat(b, y, n);
  
  writeln(res);
end.