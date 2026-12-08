program Soal1;
uses crt;

var
  n, i, j: integer;
  pilihan: char;

begin
  clrscr;

  repeat
  write('Masukkan sisi bingkai: ');
  readln(n);
  if (n < 3) or (n > 20) then
    writeln('Nilai tidak valid.');
until (n >= 3) and (n <= 20);

for i := 1 to n do
begin
  for j := 1 to i do
    write('*');
  writeln;
end;

end.

