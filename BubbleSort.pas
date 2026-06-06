program crt;
type
  mass = array[1..100] of longint;
procedure BubbleSort(var a : mass; n : longint);
var
  i, j, temp : longint;
begin
  for i := 1 to n - 1 do
  begin
    for j := n - 1 downto i do
    begin
      if a[j + 1] < a[j] then
      begin
        temp := a[j];
        a[j] := a[j + 1];
        a[j + 1] := temp;
      end;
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
  BubbleSort(a, n);
  for i := 1 to n do
  begin
    write(a[i], ' ');
  end;
end.