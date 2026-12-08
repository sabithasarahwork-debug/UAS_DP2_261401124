program Soal3;
Uses crt;

function HitungDiskon(total:  real): real;
begin
    if(total < 200000)then
        writeln('Tidak ada diskon, totalnya: ', total)
    else
        HitungDiskon := total*0.10;
        write('Anda dapat diskon 10%. Total belanja: ', total);
end;


var
    a1: integer;

begin
    clrscr;
    write('Masukkan angka 1: ');
    readln(a1);
    writeln('Jumlah: ', HitungDiskon(a1):2:0);

end.

    // function HitungDiskon(total: longint): longint;
    // begin
    // write('Masukkan total belanjaan anda: ');
    // readln(total);
    // if(total >= 200000)then
    //     begin
    //         total:= total*0.10
    //         writeln('Anda mendapatkan diskon 10%')
    //         write('Total belanja anda sekarang: ', total)
    //     end
    // else
    //     write('Total belanja invalid');
    // end;
    // HitungDiskon(total);

end.


