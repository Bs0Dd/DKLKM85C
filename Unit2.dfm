object Form2: TForm2
  Left = 1338
  Top = 385
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsDialog
  Caption = 'Set LTK for checksum'
  ClientHeight = 183
  ClientWidth = 302
  Color = clBtnFace
  Constraints.MaxHeight = 300
  Constraints.MaxWidth = 350
  Constraints.MinHeight = 183
  Constraints.MinWidth = 302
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
  object Label1: TLabel
    Left = 17
    Top = 8
    Width = 260
    Height = 13
    Caption = 'Set your own Long-Time Key (DKL) to get a checksum:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Edit1: TEdit
    Left = 35
    Top = 32
    Width = 41
    Height = 21
    TabOrder = 0
    OnChange = Edit1Change
    OnKeyDown = onKeyDown
    OnKeyPress = onKeyPress
  end
  object Edit2: TEdit
    Left = 83
    Top = 32
    Width = 41
    Height = 21
    TabOrder = 1
    OnChange = Edit1Change
    OnKeyDown = onKeyDown
    OnKeyPress = onKeyPress
  end
  object Edit3: TEdit
    Left = 131
    Top = 32
    Width = 41
    Height = 21
    TabOrder = 2
    OnChange = Edit1Change
    OnKeyDown = onKeyDown
    OnKeyPress = onKeyPress
  end
  object Edit4: TEdit
    Left = 179
    Top = 32
    Width = 41
    Height = 21
    TabOrder = 3
    OnChange = Edit1Change
    OnKeyDown = onKeyDown
    OnKeyPress = onKeyPress
  end
  object Edit5: TEdit
    Left = 227
    Top = 32
    Width = 41
    Height = 21
    TabOrder = 4
    OnChange = Edit1Change
    OnKeyDown = onKeyDown
    OnKeyPress = onKeyPress
  end
  object Edit6: TEdit
    Left = 35
    Top = 60
    Width = 41
    Height = 21
    TabOrder = 5
    OnChange = Edit1Change
    OnKeyDown = onKeyDown
    OnKeyPress = onKeyPress
  end
  object Edit7: TEdit
    Left = 83
    Top = 60
    Width = 41
    Height = 21
    TabOrder = 6
    OnChange = Edit1Change
    OnKeyDown = onKeyDown
    OnKeyPress = onKeyPress
  end
  object Edit8: TEdit
    Left = 131
    Top = 60
    Width = 41
    Height = 21
    TabOrder = 7
    OnChange = Edit1Change
    OnKeyDown = onKeyDown
    OnKeyPress = onKeyPress
  end
  object Edit9: TEdit
    Left = 179
    Top = 60
    Width = 41
    Height = 21
    TabOrder = 8
    OnChange = Edit1Change
    OnKeyDown = onKeyDown
    OnKeyPress = onKeyPress
  end
  object Edit10: TEdit
    Left = 227
    Top = 60
    Width = 41
    Height = 21
    TabOrder = 9
    OnChange = Edit1Change
    OnKeyDown = onKeyDown
    OnKeyPress = onKeyPress
  end
  object Edit11: TEdit
    Left = 35
    Top = 88
    Width = 41
    Height = 21
    TabOrder = 10
    OnChange = Edit1Change
    OnKeyDown = onKeyDown
    OnKeyPress = onKeyPress
  end
  object Edit12: TEdit
    Left = 83
    Top = 88
    Width = 41
    Height = 21
    TabOrder = 11
    OnChange = Edit1Change
    OnKeyDown = onKeyDown
    OnKeyPress = onKeyPress
  end
  object Edit13: TEdit
    Left = 131
    Top = 88
    Width = 41
    Height = 21
    TabOrder = 12
    OnChange = Edit1Change
    OnKeyDown = onKeyDown
    OnKeyPress = onKeyPress
  end
  object Edit14: TEdit
    Left = 179
    Top = 88
    Width = 41
    Height = 21
    TabOrder = 13
    OnChange = Edit1Change
    OnKeyDown = onKeyDown
    OnKeyPress = onKeyPress
  end
  object Edit15: TEdit
    Left = 227
    Top = 88
    Width = 41
    Height = 21
    TabOrder = 14
    OnChange = Edit1Change
    OnKeyDown = onKeyDown
    OnKeyPress = onKeyPress
  end
  object Edit16: TEdit
    Left = 35
    Top = 116
    Width = 41
    Height = 21
    TabOrder = 15
    OnChange = Edit1Change
    OnKeyDown = onKeyDown
    OnKeyPress = onKeyPress
  end
  object Edit17: TEdit
    Left = 83
    Top = 116
    Width = 41
    Height = 21
    TabOrder = 16
    OnChange = Edit1Change
    OnKeyDown = onKeyDown
    OnKeyPress = onKeyPress
  end
  object Edit18: TEdit
    Left = 131
    Top = 116
    Width = 41
    Height = 21
    TabOrder = 17
    OnChange = Edit1Change
    OnKeyDown = onKeyDown
    OnKeyPress = onKeyPress
  end
  object Edit19: TEdit
    Left = 179
    Top = 116
    Width = 41
    Height = 21
    TabOrder = 18
    OnChange = Edit1Change
    OnKeyDown = onKeyDown
    OnKeyPress = onKeyPress
  end
  object Edit20: TEdit
    Left = 227
    Top = 116
    Width = 41
    Height = 21
    TabOrder = 19
    OnChange = Edit1Change
    OnKeyDown = onKeyDown
    OnKeyPress = onKeyPress
  end
  object Button3: TButton
    Left = 178
    Top = 152
    Width = 49
    Height = 25
    Caption = 'Ok'
    ModalResult = 1
    TabOrder = 20
    OnClick = Button3Click
  end
  object Button4: TButton
    Left = 235
    Top = 152
    Width = 57
    Height = 25
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 21
  end
  object Button5: TButton
    Left = 11
    Top = 152
    Width = 43
    Height = 25
    Caption = 'Copy'
    TabOrder = 22
    OnClick = Button5Click
  end
  object Button6: TButton
    Left = 63
    Top = 152
    Width = 41
    Height = 25
    Caption = 'Clear'
    TabOrder = 23
    OnClick = Button6Click
  end
end
