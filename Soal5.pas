program Soal5;
const MAX = 100;
type
  TBarang = record
    nama  : string[30];
    stok  : integer;
    harga : longint;
  end;
  TGudang = array[1..MAX] of TBarang;
 
procedure TambahData(var g: TGudang; var n: integer);
begin
  if n >= MAX then begin
    writeln('Data penuh!');
    exit;
  end;
  n := n + 1;
  write('Nama  : '); readln(g[n].nama);
  write('Stok  : '); readln(g[n].stok);
  write('Harga : '); readln(g[n].harga);
  writeln('Data tersimpan.');
end;
 
procedure TampilData(const g: TGudang; n: integer);
var i: integer;
begin
  if n = 0 then
    writeln('Data masih kosong.')
  else begin
    writeln('No  Nama                             Stok     Harga');
    for i := 1 to n do
      writeln(i:2, '  ', g[i].nama:30, g[i].stok:8, g[i].harga:10);
  end;
end;
 
procedure CariData(const g: TGudang; n: integer);
var i: integer; kunci: string[30]; ketemu: boolean;
begin
  write('Nama barang: '); readln(kunci);
  ketemu := false;
  for i := 1 to n do
    if g[i].nama = kunci then begin
      writeln('Ketemu: ', g[i].nama, ', stok ', g[i].stok, ', harga ', g[i].harga);
      ketemu := true;
    end;
  if not ketemu then writeln('Barang tidak ditemukan.');
end;
 
procedure Rekap(const g: TGudang; n: integer);
var i, termahal: integer; totalStok: longint; nilai: longint;
begin
  if n = 0 then begin
    writeln('Data masih kosong.');
    exit;
  end;
  totalStok := 0; nilai := 0; termahal := 1;
  for i := 1 to n do begin
    totalStok := totalStok + g[i].stok;
    nilai := nilai + g[i].stok * g[i].harga;
    if g[i].harga > g[termahal].harga then termahal := i;
  end;
  writeln('Jumlah jenis barang : ', n);
  writeln('Total stok          : ', totalStok);
  writeln('Total nilai gudang  : ', nilai);
  writeln('Termahal            : ', g[termahal].nama);
end;
 
var
  gudang  : TGudang;
  n       : integer;
  pilihan : integer;
begin
  n := 0;
  repeat
    writeln;
    writeln('===== MENU GUDANG =====');
    writeln('1. Tambah barang');
    writeln('2. Tampil semua');
    writeln('3. Cari barang');
    writeln('4. Rekap');
    writeln('0. Keluar');
    write('Pilih: '); readln(pilihan);
    case pilihan of
      1: TambahData(gudang, n);
      2: TampilData(gudang, n);
      3: CariData(gudang, n);
      4: Rekap(gudang, n);
      0: writeln('Terima kasih!');
    else
      writeln('Pilihan tidak valid!');
    end;
  until pilihan = 0;
end.
