program crt;
var
  a : array[1..100] of longint;
  b : array[1..100] of longint;
  n, i, max, c, count, g : longint;
begin
  max := -999999; 
  readln(n);
  readln(c);
  for i := 1 to n do
  begin
    read(a[i]);
    if a[i] > max then
    begin
      max := a[i];  
    end;
  end;
  i := 1;
  g := 1;
  while (g <= n) do
  begin
    b[i] := a[g];
    if (a[g] = max) then
    begin
      b[i] := c;
      i := i + 1;
      b[i] := a[g];
    end;
    i := i + 1;
    g := g + 1;
  end;
  count := i;
  for i := 1 to count-1 do
  begin
    write(b[i], ' ');  
  end;
end.