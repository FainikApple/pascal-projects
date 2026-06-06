program crt;
function prostoe(x : longint) : boolean;
var
  o : integer;
  flag_1 : boolean;
begin
  flag_1 := true;
  
  for o := 2 to x-1 do
  begin
    if x mod o = 0 then flag_1 := false;
  end;
  
  if flag_1 then prostoe := true
  else prostoe := false;
end;

var
  n, a, b, i, g : integer;
  found : boolean;
begin
  found := true;
  readln(n);
  a := 0;
  b := 0;
  i := 2;
  while (i <= n div 2) and found do
  begin
    g := n - i;
    if prostoe(i) and prostoe(g) then
    begin
      a := i;
      b := g;
      found := false;
    end;
    i := i + 1;
  end;
  if b > a then writeln(a, ' ', b)
  else if a > b then writeln(b, ' ', a)
  else if (a = 0) and (b = 0) then writeln('0 0')
  else writeln(a, ' ', b);
end.