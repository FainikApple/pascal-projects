program crt;
type
  mass = array[1..100] of longint;
procedure SelectionSort (var a : mass; n : longint);
var
  i, j, temp, min : longint;
begin
  for i := 1 to n - 1 do
  begin
    min := i;
    for j := i + 1 to n do
    begin
      if a[j] < a[min] then min := j
    end;
    if i <> min then
    begin
      temp := a[i];
      a[i] := a[min];
      a[min] := temp;
    end;
  end;
end;

var
  a : mass;
  i, n : longint;
begin
  readln(n);
  for i := 1 to n do
  begin
    read(a[i]);
  end;
  SelectionSort(a, n);
  for i := 1 to n do
  begin
    write(a[i], ' ');
  end;
end.