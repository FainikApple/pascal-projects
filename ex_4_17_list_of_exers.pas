program crt;
var
  a: array[1..100] of longint;
  n, i, c, tmp : longint;
begin
  readln(n);
  for i := 1 to n do
  begin
    read(a[i]);
  end;
  readln(c);
  write('before: ');
  for i := 1 to n do
  begin
    write(a[i], ' ');
  end;
  writeln('');
  write('after: ');
  tmp := a[1];
  while c > 0 do
  begin
    tmp := a[n];
    for i := n downto 1 do
    begin
      a[i+1] := a[i];  
    end;
    a[1] := tmp;
    c := c - 1;
  end;
  for i := 1 to n do
  begin
    write(a[i], ' ');  
  end;
end.