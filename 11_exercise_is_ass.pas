program crt;
var
  a : array[1..10000] of longint;
  x : array[1..10000] of longint;
  n, i, b, c, copy, count : longint;
  flag : boolean;
begin
  count := 0;
  flag := False;
  readln(n);
  for i := 1 to n do
  begin
    read(a[i]);
  end;
  
  for i := 1 to n do
  begin
    flag := False;
    c := i;
    b := a[i];
    for c := c + 1 to n do
    begin
      if (b = a[c]) and (copy <> b) then 
      begin  
        copy := a[c];
        flag := True;
      end;
    end;
    if flag then
    begin
      count := count + 1;
      x[count] := copy;
    end;
  end;
  
  for i := 1 to count do
  begin
    write(x[i], ' ');
  end;
  
  if count = 0 then writeln('0');
end.