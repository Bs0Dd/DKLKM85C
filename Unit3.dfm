object Form3: TForm3
  Left = 604
  Top = 286
  BorderStyle = bsDialog
  Caption = 'Key generation...'
  ClientHeight = 473
  ClientWidth = 592
  Color = clBtnFace
  Constraints.MaxHeight = 500
  Constraints.MaxWidth = 600
  Constraints.MinHeight = 500
  Constraints.MinWidth = 600
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 8
    Top = 8
    Width = 577
    Height = 425
    Caption = 'Move your mouse in this area to generate a new key.'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    OnMouseMove = Mouse
    object ProgressBar1: TProgressBar
      Left = 40
      Top = 232
      Width = 497
      Height = 25
      Max = 50
      TabOrder = 0
    end
  end
  object Button1: TButton
    Left = 240
    Top = 440
    Width = 113
    Height = 25
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 1
  end
end
