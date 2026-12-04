object frmBitacora: TfrmBitacora
  Left = 240
  Top = 100
  BorderStyle = bsSingle
  Caption = 'Bit'#225'cora de eventos'
  ClientHeight = 430
  ClientWidth = 600
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  OnActivate = FormActivate
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  TextHeight = 16
  object pnlPrincipal: TPanel
    Left = 0
    Top = 0
    Width = 600
    Height = 430
    Align = alClient
    BevelOuter = bvNone
    Color = clDarkblue
    ParentBackground = False
    TabOrder = 0
    object lblPagina: TLabel
      Left = 16
      Top = 296
      Width = 66
      Height = 16
      Caption = 'P'#225'gina: 1/3'
    end
    object sgBitacora: TStringGrid
      Left = 16
      Top = 56
      Width = 570
      Height = 225
      ColCount = 4
      FixedCols = 0
      RowCount = 9
      TabOrder = 0
    end
    object cbFiltro: TComboBox
      Left = 16
      Top = 16
      Width = 150
      Height = 24
      Style = csDropDownList
      Color = clHighlight
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ItemIndex = 0
      ParentFont = False
      TabOrder = 1
      Text = 'Todas'
      StyleElements = [seBorder]
      Items.Strings = (
        'Todas'
        'Zona 1'
        'Zona 2'
        'Zona 3'
        'Zona 4'
        'Zona 5'
        'Zona 6')
    end
    object btnFiltrar: TPanel
      Left = 180
      Top = 12
      Width = 110
      Height = 30
      Caption = 'Filtrar'
      Color = 10569485
      Cursor = crHandPoint
      ParentBackground = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      StyleElements = [seClient, seBorder]
      OnClick = btnFiltrarClick
    end
    object btnAnt: TPanel
      Left = 16
      Top = 326
      Width = 130
      Height = 36
      Caption = 'Anterior'
      Color = 10569485
      Cursor = crHandPoint
      ParentBackground = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      StyleElements = [seClient, seBorder]
      OnClick = btnAntClick
    end
    object btnSig: TPanel
      Left = 158
      Top = 326
      Width = 130
      Height = 36
      Caption = 'Siguiente'
      Color = 10569485
      Cursor = crHandPoint
      ParentBackground = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      StyleElements = [seClient, seBorder]
      OnClick = btnSigClick
    end
    object btnAgregar: TPanel
      Left = 300
      Top = 326
      Width = 130
      Height = 36
      Caption = 'Agregar'
      Color = 10569485
      Cursor = crHandPoint
      ParentBackground = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      StyleElements = [seClient, seBorder]
      OnClick = btnAgregarClick
    end
    object btnRonda: TPanel
      Left = 16
      Top = 376
      Width = 130
      Height = 36
      Caption = 'Ronda Robot'
      Color = 10569485
      Cursor = crHandPoint
      ParentBackground = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
      StyleElements = [seClient, seBorder]
      OnClick = btnRondaClick
    end
    object btnImprimir: TPanel
      Left = 158
      Top = 376
      Width = 130
      Height = 36
      Caption = 'Imprimir'
      Color = 10569485
      Cursor = crHandPoint
      ParentBackground = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
      StyleElements = [seClient, seBorder]
      OnClick = btnImprimirClick
    end
    object btnVerEmu: TPanel
      Left = 300
      Top = 376
      Width = 130
      Height = 36
      Caption = 'Ver emu'
      Color = 10569485
      Cursor = crHandPoint
      ParentBackground = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 8
      StyleElements = [seClient, seBorder]
      OnClick = btnVerEmuClick
    end
    object btnVolver: TPanel
      Left = 442
      Top = 376
      Width = 130
      Height = 36
      Caption = 'Volver'
      Color = 10569485
      Cursor = crHandPoint
      ParentBackground = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 9
      StyleElements = [seClient, seBorder]
      OnClick = btnVolverClick
    end
  end
end
