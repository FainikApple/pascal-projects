program crt;
var
  a : array[1..100] of longint;
  n, b, i, c, count, c1 : longint;
begin
  c1 := 0;
  count := 0;
  readln(n);
  for i := 1 to n do
  begin
    a[i] := i;
  end;
  readln(c);
  c := abs(c);
  n := abs(n);
  while count < (n-2) do
  begin
    for i := 1 to c do
    begin
      c1 := c1 + 1;
      if c1 > n then c1 := c1 mod n;
      if a[c1] = 0 then c1 := c1 + 1;
    end;
    a[c1] := 0;
    count := count + 1;
  end;
  for i := 1 to n do
  begin
    if a[i] <> 0 then write(a[i], ' ');
  end;
end.