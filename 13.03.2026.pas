program crt;
function prostoe(x, y : longint) : boolean;
var
  o : longint;
  flag_1, flag_2 : boolean;
begin
  flag_1 := true;
  flag_2 := true;
  
  for o := 2 to x-1 do
  begin
    if x mod o = 0 then flag_1 := false;
  end;
  
  for o := 2 to y-1 do
  begin
    if y mod o = 0 then flag_2 := false;
  end;
  
  if flag_1 and flag_2 then prostoe := true
  else prostoe := false;
end;

var
  n, a, b, i, g : longint;
begin
  readln(n);
  a := 0;
  b := 0;
  for i := 2 to n do
  begin
    for g := 2 to n do
    begin
      if (i + g = n) and (prostoe(i, g)) then
      begin
        a := i;
        b := g;
      end;
    end;
  end;
  if b > a then writeln(a, ' ', b)
  else if a > b then writeln(b, ' ', a)
  else if (a = 0) and (b = 0) then writeln('0 0')
  else writeln(a, ' ', b);
end.