unit options;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ComCtrls,
  ButtonPanel, StdCtrls, Buttons, ExtCtrls, BCListBox,
  BCPanel, IniFiles;

type
  TFontInfo = record
    FontName: string;
    FontSize: integer;
  end;

type

  { Tform_options }

  Tform_options = class(TForm)
      Bevel1: TBevel;
      btn_apply: TBitBtn;
      btn_ok: TBitBtn;
      btn_cancel: TBitBtn;
    lb_note_type: TBCListBox;
    BCPanel1: TBCPanel;
    BCPanel2: TBCPanel;
    cb_font_name: TComboBox;
    cb_font_size: TComboBox;
    memo_preview: TMemo;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    procedure btn_applyClick(Sender: TObject);
    procedure btn_cancelClick(Sender: TObject);
    procedure btn_okClick(Sender: TObject);
    procedure CancelButtonClick(Sender: TObject);
    procedure cb_font_nameSelect(Sender: TObject);
    procedure cb_font_sizeSelect(Sender: TObject);
    procedure CloseButtonClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure lb_note_typeClick(Sender: TObject);
    procedure OKButtonClick(Sender: TObject);
  private
    procedure WriteNoteFontConfig(note_type: integer; font_name: string;
      font_size: integer);
    function ReadNoteFontConfig(note_type: integer): TFontInfo;
  public

  end;

var
  form_options: Tform_options;

implementation

{$R *.lfm}

{ Tform_options }

procedure Tform_options.WriteNoteFontConfig(note_type: integer;
  font_name: string; font_size: integer);
var
  ini: TIniFile;
  note_type_array: array [0..3] of string = ('text', 'markdown', 'code', 'rich');
begin
  ini := TIniFile.Create(ExtractFilePath(ParamStr(0)) + 'config.ini');
  try
    ini.WriteString('editor', Format('%s_font_name', [note_type_array[note_type]]),
      font_name);
    ini.WriteInteger('editor', Format('%s_font_size', [note_type_array[note_type]]),
      font_size);
  finally
    ini.Free;
  end;
end;

function Tform_options.ReadNoteFontConfig(note_type: integer): TFontInfo;
var
  ini: TIniFile;
  note_type_array: array [0..3] of string = ('text', 'markdown', 'code', 'rich');
  font_name: string;
  font_size: integer;
  font_info: TFontInfo;
begin
  ini := TIniFile.Create(ExtractFilePath(ParamStr(0)) + 'config.ini');
  try
    font_name := ini.ReadString('editor', Format('%s_font_name',
      [note_type_array[note_type]]), '宋体');
    font_size := ini.ReadInteger('editor', Format('%s_font_size',
      [note_type_array[note_type]]), 9);
    font_info.FontName := font_name;
    font_info.FontSize := font_size;
  finally
    ini.Free;
  end;
  Result := font_info;
end;

procedure Tform_options.CancelButtonClick(Sender: TObject);
begin
  self.Close;
end;

procedure Tform_options.btn_applyClick(Sender: TObject);
var
  note_type: integer;
begin
  note_type := lb_note_type.ItemIndex;
  self.WriteNoteFontConfig(note_type, cb_font_name.Text, StrToInt(cb_font_size.Text));
end;

procedure Tform_options.btn_cancelClick(Sender: TObject);
begin
    self.Close;
end;

procedure Tform_options.btn_okClick(Sender: TObject);
var
  note_type: integer;
begin
  note_type := lb_note_type.ItemIndex;
  self.WriteNoteFontConfig(note_type, cb_font_name.Text, StrToInt(cb_font_size.Text));
  self.Close;
end;

procedure Tform_options.cb_font_nameSelect(Sender: TObject);
begin
  memo_preview.Font.Name := cb_font_name.Text;
end;

procedure Tform_options.cb_font_sizeSelect(Sender: TObject);
begin
  memo_preview.Font.Size := StrToInt(cb_font_size.Text);
end;

procedure Tform_options.CloseButtonClick(Sender: TObject);
var
  note_type: integer;
begin
  note_type := lb_note_type.ItemIndex;
  self.WriteNoteFontConfig(note_type, cb_font_name.Text, StrToInt(cb_font_size.Text));
end;

procedure Tform_options.FormShow(Sender: TObject);
var
  i: integer;
  font_size_array: array [0..16] of
  integer = (8, 9, 10, 11, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 36, 48, 72);
  font_info :TFontInfo;
begin
  // 初始化字体及字号列表
  for i := 0 to screen.Fonts.Count - 1 do
  begin
    cb_font_name.Items.Add(screen.Fonts[i]);
  end;
  cb_font_name.ItemIndex:= 0;

  for i := Low(font_size_array) to High(font_size_array) do
  begin
    cb_font_size.Items.Add(IntToStr(font_size_array[i]));
  end;
  cb_font_size.ItemIndex:= 0;

  // 默认选择文本文件
  lb_note_type.Selected[0] := True;
  font_info := self.ReadNoteFontConfig(0);
  cb_font_name.Text := font_info.FontName;
  cb_font_size.Text:= IntToStr(font_info.FontSize);
  memo_preview.Font.Name:= font_info.FontName;
  memo_preview.Font.Size:= font_info.FontSize;
end;

procedure Tform_options.lb_note_typeClick(Sender: TObject);
var
  font_info :TFontInfo;
  note_type :Integer;
begin
  note_type := lb_note_type.ItemIndex;
  font_info := self.ReadNoteFontConfig(note_type);
  cb_font_name.Text:= font_info.FontName;
  cb_font_size.Text:= IntToStr(font_info.FontSize);
  memo_preview.Font.Name:= font_info.FontName;
  memo_preview.Font.Size:= font_info.FontSize;
end;

procedure Tform_options.OKButtonClick(Sender: TObject);
begin
  self.Close;
end;

end.
