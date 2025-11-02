unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Math, ClipBrd, ExtCtrls;

type
  BArr = array of byte;
  TForm1 = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Image1: TImage;
    Label1: TLabel;
    Memo1: TMemo;
    Button4: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Button4Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;
  edis: array [1..22] of TEdit;
  EROUND: byte;
  key: BArr;

const
  Table_1: array [0..99] of byte =
             ( $06, $0E, $28, $42, $56, $08, $52, $55, $4D, $44,
               $43, $02, $1A, $17, $35, $33, $61, $46, $30, $39,
               $3A, $25, $18, $0B, $00, $4A, $10, $51, $5F, $34,
               $21, $2D, $2B, $5A, $57, $3E, $3F, $11, $49, $63,
               $09, $26, $23, $07, $4E, $32, $22, $2E, $48, $03,
               $01, $0D, $13, $0F, $3B, $59, $41, $62, $2C, $36,
               $40, $1F, $5B, $0C, $47, $53, $3C, $20, $60, $4C,
               $14, $50, $1B, $04, $5E, $24, $3D, $5D, $27, $0A,
               $5C, $31, $2A, $58, $37, $2F, $12, $4F, $1E, $29,
               $05, $38, $1C, $45, $16, $19, $1D, $54, $15, $4B);
  cs_mask: array [0..9] of Byte = ( 1, 0, 7, 5, 3, 2, 9, 8, 4, 6 );

implementation

uses Unit2, Unit3;

{$R *.dfm}

procedure TForm1.FormShow(Sender: TObject);
begin
    Randomize;
    //SetLength(key, 50);
    //Form3.ShowModal;

    // Direct DFM declaration adds a stupid CRLF at the end, I dont need it!
    Form1.Memo1.Text := 'Click "Generate!" button to get a new LTK/DKL key'+
       #13+#10+'or click "Custom" button to get a checksum for your own key.';

    edis[1] := Form2.Edit1;
    edis[2] := Form2.Edit2;
    edis[3] := Form2.Edit3;
    edis[4] := Form2.Edit4;
    edis[5] := Form2.Edit5;
    edis[6] := Form2.Edit6;
    edis[7] := Form2.Edit7;
    edis[8] := Form2.Edit8;
    edis[9] := Form2.Edit9;
    edis[10] := Form2.Edit10;
    edis[11] := Form2.Edit11;
    edis[12] := Form2.Edit12;
    edis[13] := Form2.Edit13;
    edis[14] := Form2.Edit14;
    edis[15] := Form2.Edit15;
    edis[16] := Form2.Edit16;
    edis[17] := Form2.Edit17;
    edis[18] := Form2.Edit18;
    edis[19] := Form2.Edit19;
    edis[20] := Form2.Edit20;
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
    Clipboard.AsText := Form1.Memo1.Text;
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
    Form1.Memo1.Text := '';
end;

function elementary_round(data, key: BArr; offset: byte): BArr;
var R0, R2: byte;
begin
    R0 := (table_1[EROUND] + key[offset]) mod 100; // Range 0 to 99.
    R2 := data[offset mod 10];
    EROUND := (100 + EROUND + R0 - R2) mod 100; // Range 0 to 99.
    data[offset mod 10] := R0;

    Result:= data;
end;

function full_round(data, key: BArr): BArr;
var i: integer;
begin
    for i := 0 to 49 do
    begin
        data := elementary_round(data, key, i);
    end;

    Result:= data;
end;

function sum_digsb(bu: BArr): integer;
var retv : integer;
var i: integer;
begin
    retv := 0;
    for i := 0 to High(bu) do
    begin
        retv := retv + bu[i];
    end;

    Result:= retv;
end;

function arcop(into, from: Barr; ipos: integer): BArr;
var i: integer;
begin
    for i := 0 to High(from) do
    begin
        into[i+ipos] := from[i];
    end;

    Result := into;
end;

function stream(mrk, key: BArr; blocks_n: integer): BArr;
var buffer, temp, temp2, new_key: BArr;
    i: integer;
begin
    SetLength(buffer, 10);
    buffer:= arcop(buffer, mrk, 0);
    buffer:= arcop(buffer, mrk, 5);

    EROUND := sum_digsb(buffer) mod 100;

    SetLength(temp, 60);

    for i := 0 to 5 do
    begin
        buffer := full_round(buffer, key);
        temp := arcop(temp, buffer, i*10);
    end;

    SetLength(new_key, 50);
    for i := 0 to 49 do
    begin
        new_key[i] := (key[i] + temp[i]) mod 100;  // Range 0 to 99.
    end;

    SetLength(temp2, blocks_n*10);

    for i := 0 to blocks_n-1 do
    begin
        buffer := full_round(buffer, new_key);
        temp2 := arcop(temp2, buffer, i*10);
    end;

    Result:= temp2;
end;

function checksum(key: BArr): BArr;
var mrk: BArr;
    cs_raw, cs: BArr;
    i: integer;
begin
    SetLength(mrk, 5);
    mrk[0] := $4A;
    mrk[1] := $38;
    mrk[2] := $0E;
    mrk[3] := $21;
    mrk[4] := $09;

    cs_raw := stream(mrk, key, 1);

    SetLength(cs, 10);
    for i := 0 to 4 do
    begin
        cs[i * 2] := (10 + cs_raw[i] div 10 - cs_mask[i * 2]) mod 10;
        cs[i * 2 + 1] := (10 + cs_raw[i] mod 10 - cs_mask[i * 2 + 1]) mod 10;
    end;

    Result:= cs;
end;

procedure docheck(Custom: boolean);
var cs: BArr;
    skey: String;
    i: integer;
begin
    skey := '';
    SetLength(key, 50);

    if Custom then
      begin
         for i:= 1 to 20 do skey := skey + edis[i].Text;
         for i:= 0 to 49 do key[i] := (ord(skey[i * 2 + 1])-48)*10 + (ord(skey[i * 2 + 2])-48);
      end
    else
      begin
         Form3.Position := poMainFormCenter;
         if (Form3.ShowModal = mrCancel) then exit;
         for i:=0 to 49 do skey := skey + Format('%.2d', [key[i]]);
      end;

    cs := checksum(key);
    for i:= 0 to High(cs) do skey := skey + IntToStr(cs[i]);

    i := 106;

    while i > 1 do
    begin
         Insert(' ', skey, i);
         i := i-5;
    end;

    Form1.Memo1.text := skey;
end;

procedure TForm1.Button3Click(Sender: TObject);
begin
    docheck(false);
end;


procedure TForm1.Button4Click(Sender: TObject);
begin
    Form2.Position := poMainFormCenter;
    if (Form2.ShowModal = mrOk) then docheck(true);
end;

end.
