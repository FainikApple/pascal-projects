program crt;
type
  mas = array[1..100] of longint;
function SelectionSort(a : mas; n : longint) : longint;
var
  i, j, min, c, count : longint;
begin
  count := 0;
  for i := 1 to n - 1 do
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
      count := count + 1;
    end;
  end;
  SelectionSort := count;
end;  
function BubbleSort (var a : mas; n : longint) : longint;
var
  i, j, c, count : longint;
begin
  count := 0;
  for i := 1 to n - 1 do
  begin
    for j := n - 1 downto i do
    begin
      if a[j+1] < a[j] then
      begin
        count := count + 1;
        c := a[j];
        a[j] := a[j+1];
        a[j+1] := c;
      end;
    end;
  end;
  BubbleSort := count;
end;
var
  a : mas;
  n, i, c1, c2 : longint;
begin
  readln(n);
  for i := 1 to n do
  begin
    read(a[i]);
  end;
  c1 := BubbleSort(a, n);
  c2 := SelectionSort(a, n);
  if c1 = 0 then c2 := 0;
  write(c1, ' ', c2);
end.
