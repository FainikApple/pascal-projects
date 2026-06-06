program crt;
type
  Tarray = array [1..5, 1..5] of longint;
procedure printing (a, b : Tarray; i, g : longint);
begin
  for i := 1 to 5 do
  begin
    for g := 1 to 5 do
    begin
      write(a[i, g]);
      write(' ');
    end;
    write('    ');
    for g := 1 to 5 do
    begin
      write(b[i, g]);
      write(' '); 
    end;
    writeln('');
  end;
end;

function multiplying (x, i, g : longint; a, b : Tarray) : longint;
var
  k := 0;
begin
  for i := 1 to 5 do
  begin
    k := k + a[i, x] + b[x, i];
  end;
  multiplying := k;
end;

var
  a : Tarray;
  b : Tarray;
  i, g : longint;
  resultik := 0;
  x : longint;
begin
  randomize();
  for i := 1 to 5 do
  begin
    for g := 1 to 5 do
    begin
      a[i, g] := random(1, 9);
      b[i, g] := random(1, 9);
    end;
  end;
  printing(a, b, i, g);
  writeln('');
  read(x);
  resultik := multiplying(x, i, g, a, b);
  writeln(resultik);
end.