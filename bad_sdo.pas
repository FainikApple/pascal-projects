program crt;
var
  s, s1 : string;
  a, b, count, code : longint;
begin
  readln(s);
  s1 := '';
  a := 1;
  count := 0;
  while a <= length(s) do
  begin
    if Copy(s, a, 1) <> ' ' then
    begin
      repeat
        s1 := s1 + Copy(s, a, 1);
        a := a + 1;
      until (Copy(s, a, 1) = ' ') or (Copy(s, a, 1) = '');
      Val(s1, b, code);
      if (code = 0) and (b > 9) then count := count + 1;
      s1 := '';
    end;
    a := a + 1;
  end;
  writeln(count);
end.
  
  