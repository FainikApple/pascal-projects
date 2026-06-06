program crt;
var
  s, s1 : string;
  a, b : longint;
begin
  readln(s);
  s1 := '';
  a := Pos('(', s);
  b := Pos(')', s);
  a := a + 1;
  b := b - 1;
  while a <= b do
  begin
    s1 := s1 + Copy(s, a, 1);
    a := a + 1;
  end;
  write(s1);
end.