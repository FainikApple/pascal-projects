program crt;
var
  a : array[1..15] of longint;
  n, i, g, count, tmp : longint;
begin
  count := 0;
  readln(n);
  for i := 1 to n do
  begin
    read(a[i]);
  end;
  for i := 1 to n do
  begin
    if a[i] < 0 then
    begin
      count := count + 1;
      for g := i to n + count do
      begin
        tmp := a[g];
        a[g] := a[g+1];
        a[g+1] := tmp;
      end;
    end;
  end;
  for i := 1 to n - count + 1 do
  begin
    if a[i] <> 0 then write(a[i], ' ');  
  end;
end.