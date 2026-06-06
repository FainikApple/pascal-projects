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
  for i := 1 to n do
  begin
    write(a[i], ' ');
  end;
end;
function FindingUniqueElements(var b : mas; a : mas; n : longint) : longint;
var
  i, c, j, temp : longint;
  flag : boolean;
begin
  c := 1;
  b[1] := a[1];
  for i := 2 to n do
  begin
    temp := a[i];
    if a[i] <> b[c] then
    begin
      c := c + 1;
      b[c] := a[i];
    end;
  end;
  FindingUniqueElements := c;
end;
var
  arr : mas;
  b : mas;
  i, n, count : longint;
begin
  count := 1;
  readln(n);
  for i := 1 to n do
  begin
    read(arr[i]);
  end;
  SelectionSort(arr, n);
  writeln('');
  count := FindingUniqueElements(b, arr, n);
  if count < 3 then writeln('NO')
  else writeln(b[3]);
end.