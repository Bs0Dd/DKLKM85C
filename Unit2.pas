unit Unit2;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Math, ExtCtrls, ClipBrd, Unit1;

type
  TForm2 = class(TForm)
    Label1: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Edit4: TEdit;
    Edit5: TEdit;
    Edit6: TEdit;
    Edit7: TEdit;
    Edit8: TEdit;
    Edit9: TEdit;
    Edit10: TEdit;
    Edit11: TEdit;
    Edit12: TEdit;
    Edit13: TEdit;
    Edit14: TEdit;
    Edit15: TEdit;
    Edit16: TEdit;
    Edit17: TEdit;
    Edit18: TEdit;
    Edit19: TEdit;
    Edit20: TEdit;
    Button3: TButton;
    Button4: TButton;
    Button5: TButton;
    Button6: TButton;
    procedure Button5Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure onKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure onKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form2: TForm2;
  checken: boolean = false;

implementation

{$R *.dfm}

procedure TForm2.FormShow(Sender: TObject);
begin
    checken := true;
end;

procedure TForm2.Button5Click(Sender: TObject);
var skey : string;
    i: integer;
begin
    for i:= 1 to 20 do if Length(edis[i].Text) > 0 then skey := skey + edis[i].Text + ' ';
    Clipboard.AsText := Copy(skey, 1, Length(skey)-1);
end;

procedure TForm2.Button6Click(Sender: TObject);
var i: integer;
begin
    checken := false;
    for i:= 1 to 20 do edis[i].Text := '';
    checken := true;
end;

procedure TForm2.Edit1Change(Sender: TObject);
var tfid, code : byte;
    Curs, i: integer;
    ttext : string;
begin
    if (checken) then
    begin
        checken := false;
        tfid := (Sender As TEdit).TabOrder+1;

        for i:=1 to 20 do Ttext := Ttext + edis[i].Text;
        //writeln('ttext ', ttext);

        curs := edis[tfid].SelStart+(5*(tfid-1));
        //writeln('curs ',curs);

        i:=1;
        while I <= Length(Ttext) do
            begin
                Code := Ord(Ttext[i]);
                if not (((Code >= 48) and (Code <= 57))) then
                    begin
                        Ttext := StringReplace(Ttext, Ttext[i], '', []);
                        Curs := Curs - 1;
                        I := I - 1;
                    end;
                    I := I + 1;
            end;

        if Curs > Length(Ttext) then Curs := Length(Ttext)
        else if Curs > 100 then Curs := 100;
        //writeln('!curs ',curs);


        for i:=1 to 20 do edis[i].Text := Copy(Ttext, (5*(i-1))+1, 5);

        if (Curs = 100) then Button3.SetFocus
        else begin i := (Curs div 5)+1; edis[i].SetFocus; edis[i].Selstart := Curs-5*(i-1); end;
        checken := true;
    end;
end;

procedure TForm2.Button3Click(Sender: TObject);
var i: integer;
begin
    for i:= 1 to 20 do if (Length(edis[i].Text) < 5) then
      begin
          MessageDlg('Enter 100 digits of key to generate a checksum!', mtError, [mbOK], 0);
          ModalResult := mrNone;
          exit;
      end;
end;

procedure TForm2.onKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var tfid : byte;
begin
  //checken := false;
  //writeln('derived - ', ord(Key));
  tfid := (Sender As TEdit).TabOrder+1;
  if (Key = VK_DELETE) and (tfid <> 20) and (edis[tfid].SelStart = 5) then
      edis[tfid+1].Text := Copy(edis[tfid+1].Text, 2, 5)
  else if ((Key = VK_RIGHT) or (Key = VK_DOWN)) and (tfid <> 20) and (edis[tfid].SelStart = 5) then
      begin
          edis[tfid+1].SetFocus;
          edis[tfid+1].SelStart := 0;
      end
  else if ((Key = VK_LEFT) or (Key = VK_UP)) and (tfid <> 1) and (edis[tfid].SelStart = 0) then
      begin
          edis[tfid-1].SetFocus;
          edis[tfid-1].SelStart := 5;
      end;
  //checken := true;
end;

procedure TForm2.onKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = ^A then
  begin
    (Sender as TEdit).SelectAll;
    Key := #0;
  end
end;

end.
