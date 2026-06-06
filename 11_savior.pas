program crt;
var
  a: array[1..10000] of longint;
  n, i, j, count: integer;
  flag, flag2: boolean;
begin
  readln(n);
  for i := 1 to n do
  begin
    read(a[i]);
  end;
  flag := false;
  for i := 1 to n do
  begin
    count := 0;
    for j := 1 to n do
    begin
      if a[i] = a[j] then count := count + 1;
    end;
    if count > 1 then
    begin
      flag2 := false;
      for j := 1 to i - 1 do
      begin
        if a[j] = a[i] then flag2 := true;
      end;
      if not flag2 then
      begin
        write(a[i], ' ');
        flag := true;
      end;
    end;
  end;
  if not flag then
    writeln(0)
end.