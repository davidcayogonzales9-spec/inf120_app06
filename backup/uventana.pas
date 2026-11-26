unit uventana;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, Menus, StdCtrls
  , utexto, ucadena;

type

  { TForm1 }

  TForm1 = class(TForm)
    MainMenu1: TMainMenu;
    Memo1: TMemo;
    MenuItem1: TMenuItem;
    MenuItem10: TMenuItem;
    MenuItem11: TMenuItem;
    MenuItem12: TMenuItem;
    MenuItem13: TMenuItem;
    MenuItem14: TMenuItem;
    MenuItem2: TMenuItem;
    MenuItem3: TMenuItem;
    MenuItem4: TMenuItem;
    MenuItem5: TMenuItem;
    MenuItem6: TMenuItem;
    MenuItem7: TMenuItem;
    MenuItem8: TMenuItem;
    MenuItem9: TMenuItem;
    OD: TOpenDialog;
    SD: TSaveDialog;
    Separator1: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure MenuItem10Click(Sender: TObject);
    procedure MenuItem11Click(Sender: TObject);
    procedure MenuItem12Click(Sender: TObject);
    procedure MenuItem14Click(Sender: TObject);
    procedure MenuItem4Click(Sender: TObject);
    procedure MenuItem5Click(Sender: TObject);
    procedure MenuItem6Click(Sender: TObject);
    procedure MenuItem7Click(Sender: TObject);
    procedure MenuItem9Click(Sender: TObject);
  private
    T:Texto;
    cad:TCadena;
  public

  end;

var
  Form1: TForm1;

implementation

{$R *.lfm}

{ TForm1 }

procedure TForm1.FormCreate(Sender: TObject);
begin
  T:=Texto.inicializar();
end;

procedure TForm1.MenuItem10Click(Sender: TObject);
var                             //Boton Contar Parrafos
  linea:string;
  i:integer;
begin
  cad:=TCadena.crear();
  T.abrir();
  while(Not T.esFin())do
  begin
     T.leerln(linea);
     for i:=1 to length(linea) do
       cad.addChar(linea[i]);
     cad.addChar(char(13));
     cad.addChar(char(10));
  end;
  T.cerrar();
  showMessage('La Cantidad de Parrafos es : '+IntToStr(cad.contarParrafos()));
end;

procedure TForm1.MenuItem11Click(Sender: TObject);
var
  linea, palB: string;
  pos, i: integer;
begin
  linea := '';
  palB := InputBox('Buscar palabra', 'Palabra a buscar:', '');
  if(palB <> '')then
  begin
    cad := TCadena.crear();
    T.abrir();
    while(not T.esFin())do
    begin
      T.leerln(linea);
      cad.addPal(linea);
    end;
    T.cerrar();

    pos := cad.busqPal(palB);
    if(pos <> -1)then
    begin
      showMessage('Palabra encontrada en la posicion: ' + IntToStr(pos));
      i := 1;
      while(i <= Length(Memo1.Text))and(Copy(Memo1.Text, i, Length(palB)) <> palB)do
        i := i + 1;
      if(i <= Length(Memo1.Text))then
      begin
        Memo1.SetFocus;
        Memo1.SelStart := i - 1;
        Memo1.SelLength := Length(palB);
      end;
    end
    else
      showMessage('La palabra no existe...');
  end;
end;

procedure TForm1.MenuItem12Click(Sender: TObject);
var
  linea, palO, palR: string;
  pos: integer;
begin
  linea := '';
  palO := InputBox('Reemplazar palabra', 'Palabra a buscar:', '');
  palR := InputBox('Reemplazar palabra', 'Reemplazar por:', '');
  if(palO <> '')and(palR <> '')then
  begin
    cad := TCadena.crear();
    T.abrir();
    while(not T.esFin())do
    begin
      T.leerln(linea);
      cad.addPal(linea);
    end;
    T.cerrar();

    pos := cad.busqPal(palO);
    if(pos <> -1)then
    begin
      Memo1.Text := StringReplace(Memo1.Text, palO, palR, []);
      showMessage('Palabra reemplazada...');
    end
    else
      showMessage('La palabra no existe...');
  end;
end;

procedure TForm1.MenuItem14Click(Sender: TObject);
var
  t2: Texto;
  linea: string;
  i: integer;
begin
  linea := '';
  if(OD.Execute)then
  begin
    T.setNom(OD.FileName);
    if(OD.Execute)then
    begin
      t2 := Texto.inicializar();
      t2.setNom(OD.FileName);
      if(SD.Execute)then
      begin
        Memo1.Clear();

        T.abrir();
        while(not T.esFin())do
        begin
          T.leerln(linea);
          Memo1.Lines.Add(linea);
        end;
        T.cerrar();

        t2.abrir();
        while(not t2.esFin())do
        begin
          t2.leerln(linea);
          Memo1.Lines.Add(linea);
        end;
        t2.cerrar();

        T.setNom(SD.FileName);
        T.crear();
        for i := 0 to Memo1.Lines.Count - 1 do
          T.escribirln(Memo1.Lines.Strings[i]);
        T.cerrar();

        showMessage('Archivos fusionados...');
      end;
    end;
  end;
end;

procedure TForm1.MenuItem4Click(Sender: TObject);
begin                           //Boton NUEVO
  Memo1.Clear();
end;

procedure TForm1.MenuItem5Click(Sender: TObject);
var                             //Boton ABRIR
  linea:string;
begin
  if(OD.execute)then  //Dialogo Abrir
  begin
      T.setNom(OD.FileName);
      //T.setNom('../T6E01/misdatos.txt');
      T.abrir();
      Memo1.clear();
      while(Not T.esFin())do
      begin
         T.leerln(linea);
         Memo1.Lines.Add(linea);
      end;
      T.cerrar();
  end;
end;

procedure TForm1.MenuItem6Click(Sender: TObject);
var                             //Boton GUARDAR
  cl:integer;
begin
  T.crear();
  cl:=0;
  while(cl<=Memo1.Lines.Count)do
  begin
     T.escribirln(Memo1.Lines.Strings[cl]);
     cl := cl + 1;
  end;
  T.cerrar();
end;

procedure TForm1.MenuItem7Click(Sender: TObject);
var                             //Boton GUARDAR COMO
  cl:integer;
begin
   if(SD.execute)then    //Dialogo Guardar
   begin
      T.setNom(SD.FileName);
      //T.setNom('tusdatos.txt');
      T.crear();
      cl:=0;
      while(cl<=Memo1.Lines.Count)do
      begin
         T.escribirln(Memo1.Lines.Strings[cl]);
         cl := cl + 1;
      end;
      T.cerrar();
   end;
end;

procedure TForm1.MenuItem9Click(Sender: TObject);
var                             //Boton Cantidad Palabras
  linea:string;
begin
  cad:=TCadena.crear();
  T.abrir();
  while(Not T.esFin())do
  begin
     T.leerln(linea);
     Cad.addPal(linea);
  end;
  T.cerrar();
  showMessage('La Cantidad de Palabras es : '+IntToStr(cad.cantPal()));
end;

end.

