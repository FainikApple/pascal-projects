program crt;
type
  mass = array[1..100] of longint;

procedure SelectionSort(var a : mass; n : longint);
var
  i, j, min, temp : longint;
begin
  for i := 1 to n - 1 do
  begin
    min := i;
    for j := i + 1 to n do
    begin
      if a[j] < a[min] then min := j;
    end;
    if i <> min then
    begin
      temp := a[i];
      a[i] := a[min];
      a[min] := temp;
    end;
  end;
end;

function BinarySearch (a : mass; n : longint; x : longint) : longint;
var
  l, r, c : longint;
begin
  l := 1;
  r := n + 1;
  while l < r - 1 do
  begin
    c := (l + r) div 2;
    if x < a[c] then r := c
    else l := c;
  end;
  BinarySearch := l;
end;

var
  a : mass;
  i, n, p, x : longint;
begin
  readln(x);
  readln(n);
  for i := 1 to n do
  begin
    read(a[i]);
  end;
  SelectionSort(a, n);
  p := BinarySearch(a, n, x);
  writeln(p);
end.