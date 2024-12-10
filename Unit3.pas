unit Unit3;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, ExtCtrls;

type
  TForm3 = class(TForm)
    Panel1: TPanel;
    ProgressBar1: TProgressBar;
    Button1: TButton;
    procedure Mouse(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form3: TForm3;
  INTER: byte;
  i: byte;

implementation

uses Unit1;

{$R *.dfm}

procedure TForm3.FormShow(Sender: TObject);
begin
    i := 0;
    ProgressBar1.Position := 0;
end;

procedure TForm3.Mouse(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
      if i < 50 then
      begin
        if INTER = 0 then
        begin
          key[i] := (X and Y xor Random(100)) mod 100;
          INTER := Random(32) shl Random(100);
          inc(i);
          ProgressBar1.Position := i;
        end
        else dec(INTER);
      end
      else begin ModalResult := mrOk; exit; end
end;


end.
