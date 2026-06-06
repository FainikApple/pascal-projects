program crt;
var
  s, s1 : string;
  a, b, i : longint;
begin
  b := 0;
  readln(s);
  for i := 1 to length(s) + 1 do
  begin
    if (Copy(s, i, 1) <> ' ') and (Copy(s, i, 1) <> '') then
    begin
      if b < 1 then a := i;
      b := b + 1;
      s1 := s1 + Copy(s, i, 1)
    end
    
    else
    begin
      b := 0;
      if s1 = 'minus' then
      begin
        delete(s, a, 5);
        insert('plus', s, a);
      end;
      s1 := '';
    end;
  end;
  writeln(s);
end.