type
  mas = array[1..10000] of longint;

procedure BubbleSort (var a : mas; n : longint);
var
  i, j, c : longint;
begin
  for i := 1 to n - 1 do
  begin
    for j := n - 1 downto i do
    begin
      if a[j] < a[j+1] then
      begin
        c := a[j+1];
        a[j+1] := a[j];
        a[j] := c;
      end;
    end;
  end;
end;

function BinarySearch(var a : Mas; n : longint; x : longint) : longint;
var
  l, r, c, count, i : longint;
begin
  count := 0;
  l := 1;
  r := n + 1;
  while l < r - 1 do
  begin
    c := (l+r) div 2;
    if x < a[c] then
    begin
      r := c;
    end
    else
    begin
      l := c;
    end;
  end;
  r := c + 1;
  BinarySearch := r - l;
end;

var
  b : mas;
  i, n, count_2, x : longint;
begin
  readln(n);
  for i := 1 to n do
  begin
    read(b[i]);
  end;
  readln(x);
  BubbleSort(b, n);
  count_2 := BinarySearch(b, n, x);
  writeln(count_2);
end.
  