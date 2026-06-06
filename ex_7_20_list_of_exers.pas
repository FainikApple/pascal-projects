program crt;
const
  mass = 101;
var
  a : array[1..mass] of longint;
  sum, i, n : longint;
begin
  sum := 0;
  readln(n);
  for i := 1 to n do
  begin
    read(a[i]);
  end;
  for i := 1 to n do
  begin
    if (a[i] mod 7 = 0) and (a[i] mod 10 <> 5) then sum := sum + a[i];
  end;
  writeln(sum);
end.