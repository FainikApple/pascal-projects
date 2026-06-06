program crt;
function is_only_letts_and_nums(a : string) : boolean;
var
  symbols : string;
  i, g : longint;
  flag : boolean;
begin
  flag := True;
  i := 1;
  symbols := 'abcdefghijklmnopqrstuvwxynzABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890';
  while (i <= length(a)) and flag do
  begin
    flag := False;
    for g := 1 to length(symbols) do
    begin
      if Copy(symbols, g, 1) = Copy(a, i, 1) then flag := True;
    end;
    i := i + 1;
  end;
  if flag then is_only_letts_and_nums := True
  else is_only_letts_and_nums := False;
end;
var
  a, b : string;
  i, c, p, code : longint;
begin
  readln(a);
  b := '';
  i := 1;
  c := 0;
  while i <= length(a) do
  begin
    while Copy(a, i, 1) = ' ' do
    begin
      i := i + 1;
    end;
    repeat
      b := b + Copy(a, i, 1);
      i := i + 1;
    until (Copy(a, i, 1) = ' ') or (Copy(a, i, 1) = '');
    Val(Copy(b, 1, 1), p, code);
    if (code <> 0) and is_only_letts_and_nums(b) then c := c + 1;
    b := '';
  end;
  writeln(c);
end.
  