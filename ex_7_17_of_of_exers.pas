program crt;
var
  a : array[1..27] of longint;
  n, i, j, f, c, d: longint;
  flag : boolean;
begin
  flag := true;
  readln(n);
  readln(c, d);
  for i := 1 to n do
  begin
    read(a[i]);
  end;
  f := n + 1;
  for i := 1 to n do
  begin
    if (a[i] < c) and flag then
    begin
      f := i;
      flag := false;
    end;
  end;
  for i := n downto f do
  begin
    a[i+1] := a[i];
  end;
  a[f] := c;
  n := n + 1;
  flag := true;
  f := n + 1;
  for i := 1 to n do
  begin
    if (a[i] < d) and flag then
    begin
      f := i;
      flag := false;
    end;
  end;
  for i := n downto f do
  begin
    a[i+1] := a[i];
  end;
  a[f] := d;
  n := n + 1;
  for i := 1 to n do
  begin
    write(a[i], ' ');
  end;
end.