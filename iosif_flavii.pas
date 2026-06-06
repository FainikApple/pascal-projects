program crt;
var
  a, b, i, count : longint;
begin
  count := 0;
  readln(a);
  readln(b);
  for i := 2 to a do
  begin
    count := (count + b) mod i;  
  end;
  writeln(count+1);
end.