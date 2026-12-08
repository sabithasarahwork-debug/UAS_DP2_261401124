program Soal2;
uses crt, math, sysutils;

const MAX = 30;


var
  A: array[1..MAX] of integer;
  n, i, total: integer;
  rata: real;

begin
  clrscr;
  repeat
    write('Omzet harian toko (1..', MAX, ' Hari/Bulan): '); readln(n);
     if (n < 3) or (n > 20) then
    writeln('Nilai tidak valid.');
  until (n >= 1) and (n <= MAX);
 
  { input satu per satu dengan prompt }
  for i := 1 to n do begin
    write('Data ke-', i, ': '); readln(A[i]);
  end;
 
  for i := 1 to n do writeln('Omzet hari ke-', i, ': ', A[i]);
  writeln;

  total := 0;
  maxValue(A[1]);
  minValue(A[1]);
for i := 1 to n do begin
  total := total + A[i];
end;
rata := total / n;            
writeln('Total     : ', total);
writeln('Rata-rata : ', rata:0:2);
writeln()

end.
