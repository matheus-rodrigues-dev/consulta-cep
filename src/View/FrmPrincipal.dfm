object FrmPrincipal: TFrmPrincipal
  Left = 0
  Top = 0
  Caption = 'Consulta CEP'
  ClientHeight = 380
  ClientWidth = 447
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  TextHeight = 15
  object pnlTopo: TPanel
    Left = 0
    Top = 0
    Width = 447
    Height = 60
    Align = alTop
    BevelOuter = bvNone
    Color = clWhite
    TabOrder = 0
    object lblTitulo: TLabel
      Left = 16
      Top = 10
      Width = 100
      Height = 17
      Caption = 'Consulta de CEP'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblCEP: TLabel
      Left = 16
      Top = 34
      Width = 24
      Height = 15
      Caption = 'CEP:'
    end
    object lblStatus: TLabel
      Left = 256
      Top = 30
      Width = 191
      Height = 32
      AutoSize = False
      DragMode = dmAutomatic
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGrayText
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
      WordWrap = True
    end
    object edtCEP: TEdit
      Left = 50
      Top = 30
      Width = 90
      Height = 23
      CharCase = ecUpperCase
      MaxLength = 9
      TabOrder = 0
      OnChange = edtCEPChange
      OnKeyPress = edtCEPKeyPress
    end
    object btnConsultar: TButton
      Left = 150
      Top = 30
      Width = 100
      Height = 23
      Caption = 'Consultar'
      Default = True
      Enabled = False
      TabOrder = 1
      OnClick = btnConsultarClick
    end
  end
  object grpEndereco: TGroupBox
    Left = 8
    Top = 68
    Width = 424
    Height = 270
    Caption = ' Endere'#231'o '
    TabOrder = 1
    object lblLogradouro: TLabel
      Left = 12
      Top = 24
      Width = 65
      Height = 15
      Caption = 'Logradouro:'
    end
    object lblComplemento: TLabel
      Left = 12
      Top = 58
      Width = 80
      Height = 15
      Caption = 'Complemento:'
    end
    object lblBairro: TLabel
      Left = 12
      Top = 92
      Width = 34
      Height = 15
      Caption = 'Bairro:'
    end
    object lblCidade: TLabel
      Left = 12
      Top = 126
      Width = 40
      Height = 15
      Caption = 'Cidade:'
    end
    object lblUF: TLabel
      Left = 12
      Top = 160
      Width = 17
      Height = 15
      Caption = 'UF:'
    end
    object lblIBGE: TLabel
      Left = 12
      Top = 194
      Width = 27
      Height = 15
      Caption = 'IBGE:'
    end
    object lblDDD: TLabel
      Left = 220
      Top = 160
      Width = 27
      Height = 15
      Caption = 'DDD:'
    end
    object lblProvedor: TLabel
      Left = 12
      Top = 232
      Width = 400
      Height = 15
      AutoSize = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGrayText
      Font.Height = -10
      Font.Name = 'Segoe UI'
      Font.Style = [fsItalic]
      ParentFont = False
    end
    object edtLogradouro: TEdit
      Left = 100
      Top = 20
      Width = 310
      Height = 23
      ReadOnly = True
      TabOrder = 0
    end
    object edtComplemento: TEdit
      Left = 100
      Top = 54
      Width = 310
      Height = 23
      ReadOnly = True
      TabOrder = 1
    end
    object edtBairro: TEdit
      Left = 100
      Top = 88
      Width = 310
      Height = 23
      ReadOnly = True
      TabOrder = 2
    end
    object edtCidade: TEdit
      Left = 100
      Top = 122
      Width = 310
      Height = 23
      ReadOnly = True
      TabOrder = 3
    end
    object edtUF: TEdit
      Left = 100
      Top = 156
      Width = 50
      Height = 23
      ReadOnly = True
      TabOrder = 4
    end
    object edtIBGE: TEdit
      Left = 100
      Top = 190
      Width = 100
      Height = 23
      ReadOnly = True
      TabOrder = 5
    end
    object edtDDD: TEdit
      Left = 260
      Top = 156
      Width = 40
      Height = 23
      ReadOnly = True
      TabOrder = 6
    end
  end
end
