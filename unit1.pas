unit Unit1;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ExtCtrls, StdCtrls;

type

  { TForm1 }

  TForm1 = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    CheckBox1: TCheckBox;
    Image1: TImage;
    Timer1: TTimer;
    procedure Button1Click(Sender: TObject);
    procedure s21(Sender: TObject);
    procedure ClearF(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
  private

  public

  end;

var
  Form1: TForm1;
  bukva1:array[1..4] of TPoint;
  bukva2:array[1..5] of TPoint;
  bukva3:array[1..4] of TPoint;
  bukva4:array[1..6] of TPoint;
  bukva5:array[1..7] of TPoint;
  bukva6:array[1..4] of TPoint;

implementation

{$R *.lfm}

{ TForm1 }

procedure TForm1.FormCreate(Sender: TObject);
begin

  // 20 - отступ от края, 15 - длина символа, 10 - длина "Пробела"

  bukva1[1].X:=20; bukva1[2].X:=20;
  bukva1[3].X:=20+15; bukva1[4].X:=20+15;

  bukva2[1].X:=20+15+10; bukva2[2].X:=20+15+10;
  bukva2[3].X:=20+15+10+15; bukva2[4].X:=20+15+10+15;
  bukva2[5].X:=20+15+10;

  bukva3[1].X:=20+15*2+10*2; bukva3[2].X:=20+15*2+10*2;
  bukva3[3].X:=20+15*3+10*2; bukva3[4].X:=20+15*3+10*2;

  bukva4[1].X:=20+15*3+10*3; bukva4[2].X:=20+15*3+10*3;
  bukva4[3].X:=20+15*4+10*3; bukva4[4].X:=20+15*3+10*3;
  bukva4[5].X:=20+15*4+10*3; bukva4[6].X:=20+15*3+10*3;

  bukva5[1].X:=20+15*5+10*4; bukva5[2].X:=20+15*4+10*4;
  bukva5[3].X:=20+15*4+10*4; bukva5[4].X:=20+15*5+10*4;
  bukva5[5].X:=20+15*4+10*4; bukva5[6].X:=20+15*4+10*4;
  bukva5[7].X:=20+15*5+10*4;

  bukva6[1].X:=20+15*5+10*5+8; bukva6[2].X:=20+15*5+10*5+8;
  bukva6[3].X:=20+15*5+10*5; bukva6[4].X:=20+15*6+10*5;

  //SHEEET)) _/\_/\_/\_/\_/\_/\_/\_/\_/\_/\
  //          \/ \/ \/ \/ \/ \/ \/ \/ \/ \/
  // 10 - отступ сверху, 40 - высота символа

  bukva1[1].Y:=10+40; bukva1[2].Y:=10;
  bukva1[3].Y:=10; bukva1[4].Y:=10+40;

  bukva2[1].Y:=10+40; bukva2[2].Y:=10;
  bukva2[3].Y:=10; bukva2[4].Y:=10+15;
  bukva2[5].Y:=10+15;

  bukva3[1].Y:=10; bukva3[2].Y:=10+40;
  bukva3[3].Y:=10; bukva3[4].Y:=10+40;

  bukva4[1].Y:=10+40; bukva4[2].Y:=10;
  bukva4[3].Y:=10+9; bukva4[4].Y:=10+15;
  bukva4[5].Y:=10+15+17; bukva4[6].Y:=10+40;

  bukva5[1].Y:=10+40; bukva5[2].Y:=10+40;
  bukva5[3].Y:=10+20; bukva5[4].Y:=10+20;
  bukva5[5].Y:=10+20; bukva5[6].Y:=10;
  bukva5[7].Y:=10;

  bukva6[1].Y:=10+40; bukva6[2].Y:=10;
  bukva6[3].Y:=10; bukva6[4].Y:=10;
 clearf(sender);
  clearf(sender);
end;
function func(var x:integer):integer;
begin
func:=Round(100*Cos(x)+110);
end;

procedure TForm1.Timer1Timer(Sender: TObject);
var i:integer;
begin
if checkbox1.checked=true then
begin

for i:=1 to 4 do
begin
  if bukva1[i].y < func(bukva1[i].x) then
  bukva1[i].y:=bukva1[i].y+1;
    if bukva1[i].y > func(bukva1[i].x) then
    bukva1[i].y:=bukva1[i].y-1;
    bukva1[i].x:= bukva1[i].x+random(3)-1;
end;

for i:=1 to 5 do
begin
      if bukva2[i].y < func(bukva2[i].x) then
  bukva2[i].y:=bukva2[i].y+1;
    if bukva2[i].y > func(bukva2[i].x) then
    bukva2[i].y:=bukva2[i].y-1;
    bukva2[i].x:= bukva2[i].x+random(3)-1;
end;

for i:=1 to 4 do
begin
    if bukva3[i].y < func(bukva3[i].x) then
  bukva3[i].y:=bukva3[i].y+1;
    if bukva3[i].y > func(bukva3[i].x) then
    bukva3[i].y:=bukva3[i].y-1;
    bukva3[i].x:= bukva3[i].x+random(3)-1;
end;

for i:=1 to 6 do
begin
      if bukva4[i].y < func(bukva4[i].x) then
  bukva4[i].y:=bukva4[i].y+1;
    if bukva4[i].y > func(bukva4[i].x) then
    bukva4[i].y:=bukva4[i].y-1;
    bukva4[i].x:= bukva4[i].x+random(3)-1;
end;

for i:=1 to 7 do
begin
      if bukva5[i].y < func(bukva5[i].x) then
  bukva5[i].y:=bukva5[i].y+1;
    if bukva5[i].y > func(bukva5[i].x) then
    bukva5[i].y:=bukva5[i].y-1;
    bukva5[i].x:= bukva5[i].x+random(3)-1;
end;

for i:=1 to 4 do
begin
      if bukva6[i].y < func(bukva6[i].x) then
  bukva6[i].y:=bukva6[i].y+1;
    if bukva6[i].y > func(bukva6[i].x) then
    bukva6[i].y:=bukva6[i].y-1;
    bukva6[i].x:= bukva6[i].x+random(3)-1;
end;
clearf(sender);
s21(sender);
end;


end;

procedure TForm1.s21(Sender: TObject);
begin
  image1.Canvas.Pen.width:=2;
  image1.Canvas.Pen.Color:=Clblack;

  image1.Canvas.line(bukva1[1],bukva1[2]);
  image1.Canvas.lineto(bukva1[3]);
  image1.Canvas.lineto(bukva1[4]);

  image1.Canvas.line(bukva2[1],bukva2[2]);
  image1.Canvas.lineto(bukva2[3]);
  image1.Canvas.lineto(bukva2[4]);
  image1.Canvas.lineto(bukva2[5]);

  image1.Canvas.line(bukva3[1],bukva3[2]);
  image1.Canvas.lineto(bukva3[3]);
  image1.Canvas.lineto(bukva3[4]);

  image1.Canvas.line(bukva4[1],bukva4[2]);
  image1.Canvas.lineto(bukva4[3]);
  image1.Canvas.lineto(bukva4[4]);
  image1.Canvas.lineto(bukva4[5]);
  image1.Canvas.lineto(bukva4[6]);

  image1.Canvas.line(bukva5[1],bukva5[2]);
  image1.Canvas.lineto(bukva5[3]);
  image1.Canvas.lineto(bukva5[4]);
  image1.Canvas.lineto(bukva5[5]);
  image1.Canvas.lineto(bukva5[6]);
  image1.Canvas.lineto(bukva5[7]);

  image1.Canvas.line(bukva6[1],bukva6[2]);
  image1.Canvas.lineto(bukva6[3]);
  image1.Canvas.lineto(bukva6[4]);

  image1.Update;
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
formcreate(sender);
end;


procedure TForm1.clearF(Sender: TObject);
begin
  image1.Canvas.clear;
  image1.Update;
end;

end.

