program crt;
var
  s, s1, s2, s3 : string;
  a, b, c, x : longint;
  flag : boolean;
begin
  readln(s);
  a := 1;
  s1 := '';
  s2 := '';
  s3 := '';
  flag := false;
  while length(s) > 0 do
  begin
    if Copy(s, 1, 1) <> ' ' then
    begin
      repeat
        s1 := s1 + Copy(s, 1, 1);
        delete(s, 1, 1);
      until (Copy(s, 1, 1) = ' ') or (Copy(s, 1, 1) = '');
    end;
    x := length(s);
    repeat
      if Copy(s, a, 1) <> ' ' then
      begin
        b := a;
        repeat
          s2 := s2 + Copy(s, a, 1);
          a := a + 1;
        until (Copy(s, a, 1) = ' ') or (Copy(s, a, 1) = '');
        c := a;
      end;
      if (s1 = s2) then
      begin
        delete(s, b, c - b);
        flag := true;
      end;
      a := 1;
      s2 := '';
      b := 0;
      c := 0;
    until a > length(s);
    if (not flag) and (s1 <> '0') then s3 := s1;
    a := 1;
    s1 := '';
    s2 := '';
    flag := false;
  end;
  writeln(s3);
end.