program crt;
var
  s, s1, s2, s3 : string;
  a, b : longint;
begin
  a := 1;
  readln(s);
  s3 := s;
  s1 := 'minus';
  s2 := 'plus';
  while Pos(s1, s3) <> 0 do
  begin
    a := Pos(s1, s3);  
    if (Copy(s3, a - 1, 1) = ' ') and (Copy(s3, a + 5, 1) = ' ') then
    begin
      Delete(s, a, 5);
      Insert(s2, s, a);
      Delete(s3, a, 5);
      Insert(s2, s3, a);
    end
    
    else if (Copy(s3, a - 1, 1) = ' ') and (Copy(s3, a + 5, 1) = '') then
    begin
      Delete(s, a, 5);
      Insert(s2, s, a);
      Delete(s3, a, 5);
      Insert(s2, s3, a);
    end
    
    else if (a = 1) and ((Copy(s3, a + 5, 1) = ' ') or (Copy(s3, a + 5, 1) = '')) then
    begin
      Delete(s, a, 5);
      Insert(s2, s, a);
      Delete(s3, a, 5);
      Insert(s2, s3, a);
    end
    
    else
    begin
      Delete(s3, a, 5);
      Insert('lolol', s3, a);  
    end;
    
  end;
  writeln(s);
end.