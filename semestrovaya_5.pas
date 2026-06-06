program crt;
const
  quantity = 20000;
var
  mass_1 : array[1..quantity] of longint;
  mass_2 : array[1..quantity] of longint;
  i, n, g, temp, special_count : longint;
  is_repeating, is_the_same : boolean;
begin
  special_count := 1;
  is_the_same := False;
  is_repeating := False;
  readln(n);
  for i := 1 to n do
  begin
    read(mass_1[i]);
  end;
  for i := 1 to n do
  begin
    temp := mass_1[i];
    for g := 1 to n do
    begin
      if g > i then
      begin
        if temp = mass_1[g] then is_repeating := True;    
      end;
    end;
    for g := 1 to special_count do
    begin
      if mass_2[g] = temp then is_the_same := True;  
    end;
    if is_repeating and not is_the_same then
    begin
      mass_2[special_count] := temp;
      special_count := special_count + 1;
    end;
    is_the_same := False;
    is_repeating := False;
  end;
  for i := 1 to special_count - 1 do
  begin
    write(mass_2[i], ' ');
  end;
  if special_count = 1 then writeln('0');
end.