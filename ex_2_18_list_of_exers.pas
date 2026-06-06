type
  mas = array[1..200] of longint;
procedure SelectionSort(var a : mas; n : longint);
var
  i, j, min, c : longint;
begin
  for i := 1 to n-1 do
  begin
    min := i;
    for j := i + 1 to n do
    begin
      if a[j] > a[min] then
      begin
        min := j;
      end;
    end;
    if i <> min then
    begin
      c := a[i];
      a[i] := a[min];
      a[min] := c;
    end;
  end;
end;
var
  arr : mas;
  i, n, count, b : longint;
  flag : boolean;
begin
  count := 1;
  readln(n);
  flag := true;
  for i := 1 to n do
  begin
    read(arr[i]);
  end;
  SelectionSort(arr, n);
  for i := 1 to n do
  begin
    write(arr[i], ' ');
  end;
  i := n;
  while (n >= 3) and (i > 1) and (count < 3) do
  begin
    if arr[i] <> arr[i-1] then
    begin
      count := count + 1;
    end
    else
    begin
      count := 1;
    end;
    i := i - 1;
  end;
  writeln('');
  if count = 3 then writeln(arr[i])
  else writeln('NO');
end.
  