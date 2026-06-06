program crt;
var
  a : array[1..200] of longint;
  n, i, b : longint;
begin
  readln(n);
  readln(b);
  n := n * 2;
  for i := 1 to n do
  begin
    if i mod 2 <> 0 then read(a[i]);
  end;
  for i := 1 to n do
  begin
    if (i mod 2 = 0) and (a[i+1] mod b = 0) and (a[i+1] <> 0) then a[i] := b;
  end;
  for i := 1 to n do
  begin
    if a[i] > 0 then write(a[i], ' ');
  end;
end.