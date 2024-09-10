unit main;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, Menus, ComCtrls,
  ExtCtrls, StdCtrls, LazHelpHTML, RTTICtrls, SynEdit, BCListBox, RichView,
  RVStyle, RichMemo, JvPanel,
  JvXPCore, JvXPBar, JvPageList, JvTabBar, JvTabBarXPPainter,
  JvNavigationPane, Types, LCLType;

type

  { Tform_main }

  Tform_main = class(TForm)
    JvModernTabBarPainter1: TJvModernTabBarPainter;
    btn_new_note: TJvNavPanelButton;
    JvNavPaneStyleManager1: TJvNavPaneStyleManager;
    nav_page_list: TJvPageList;
    JvPanel1: TJvPanel;
    JvPanel2: TJvPanel;
    nav_tab_bar: TJvTabBar;
    JvXPStyleManager1: TJvXPStyleManager;
    lb_notes: TListBox;
    mn_new_code_note: TMenuItem;
    mn_new_rich_note: TMenuItem;
    mn_new_text_note: TMenuItem;
    MenuItem9: TMenuItem;
    pnl_notebook: TJvPanel;
    MenuItem1: TMenuItem;
    MenuItem2: TMenuItem;
    mn_exit: TMenuItem;
    MenuItem4: TMenuItem;
    MenuItem5: TMenuItem;
    MenuItem6: TMenuItem;
    MenuItem7: TMenuItem;
    menu_new_note: TPopupMenu;
    RVStyle1: TRVStyle;
    Separator2: TMenuItem;
    Separator1: TMenuItem;
    menu_main: TMainMenu;
    Splitter1: TSplitter;
    Splitter2: TSplitter;
    status_bar: TStatusBar;
    TreeView1: TTreeView;
    procedure lb_notesDrawItem(Control: TWinControl; Index: integer;
      ARect: TRect; State: TOwnerDrawState);
    procedure mn_exitClick(Sender: TObject);
    procedure mn_new_code_noteClick(Sender: TObject);
    procedure mn_new_rich_noteClick(Sender: TObject);
    procedure mn_new_text_noteClick(Sender: TObject);
  private

  public

  end;

var
  form_main: Tform_main;

implementation

{$R *.lfm}

{ Tform_main }

procedure Tform_main.mn_exitClick(Sender: TObject);
begin
  Application.Terminate;
end;

procedure Tform_main.lb_notesDrawItem(Control: TWinControl; Index: integer;
  ARect: TRect; State: TOwnerDrawState);
var
  round_rect: TRect;
begin
  with (Control as TListBox).Canvas do
  begin
    if odSelected in State then
    begin
      Brush.Color := RGBToColor(242, 247, 255);
      Pen.Color := RGBToColor(71, 133, 251);
    end
    else if odHotLight in State then
    begin
      Brush.Color := RGBToColor(247, 250, 255);
      Pen.Color := RGBToColor(124, 170, 249);
    end
    else
    begin
      Brush.Color := RGBToColor(255, 255, 255);
      Pen.Color := RGBToColor(255, 255, 255);
    end;
    round_rect := Rect(ARect.Left + 5, ARect.Top + 5, ARect.Right - 5, ARect.Bottom - 5);
    RoundRect(round_rect, 5, 5);

    Font.Color := clBlack;
    TextOut(ARect.Left + 10, aRect.Top + 10, (Control as TListBox).Items[Index]);
    Font.Color := RGBToColor(128, 128, 128);
    TextOut(ARect.Left + 10, aRect.Top + 30, 'abcdefg');
  end;
  //(Control as TListBox).Canvas.RoundRect(ARect.Left +2, ARect.Top +2, ARect.Right -2, ARect.Bottom -2, 5, 5);
end;

procedure Tform_main.mn_new_code_noteClick(Sender: TObject);
var
  new_tabbar: TJvTabBarItem;
  new_page: TJvCustomPage;

  edit_text: TSynEdit;
begin
  new_tabbar := self.nav_tab_bar.AddTab('新建代码笔记');
  new_page := self.nav_page_list.Pages[new_tabbar.Index];
  edit_text := TSynEdit.Create(new_page);
  edit_text.Parent := new_page;
  edit_text.Align := alClient;
  self.nav_page_list.ActivePageIndex := new_page.PageIndex;

  lb_notes.Items.Add('新建代码笔记');
end;

procedure Tform_main.mn_new_rich_noteClick(Sender: TObject);
var
  new_tabbar: TJvTabBarItem;
  new_page: TJvCustomPage;

  edit_text: TRichMemo;
begin
  new_tabbar := self.nav_tab_bar.AddTab('新建富文本笔记');
  new_page := self.nav_page_list.Pages[new_tabbar.Index];
  edit_text := TRichMemo.Create(new_page);
  edit_text.Parent := new_page;
  edit_text.Align := alClient;
  self.nav_page_list.ActivePageIndex := new_page.PageIndex;

  lb_notes.Items.Add('新建富文本笔记');
end;

procedure Tform_main.mn_new_text_noteClick(Sender: TObject);
var
  edit_text: TMemo;
  new_tabbar: TJvTabBarItem;
  new_page: TJvCustomPage;
begin
  //使用TPageControl但是展示效果不是很好。
  //new_page := self.tab_notes.AddTabSheet;
  //new_page.Caption:= '新建文本笔记';
  //edit_text := TMemo.Create(new_page);
  //edit_text.Parent := new_page;
  //edit_text.Align:= alClient;

  new_tabbar := self.nav_tab_bar.AddTab('新建文本笔记');
  new_page := self.nav_page_list.Pages[new_tabbar.Index];
  edit_text := TMemo.Create(new_page);
  edit_text.Parent := new_page;
  edit_text.Align := alClient;
  self.nav_page_list.ActivePageIndex := new_page.PageIndex;

  //lb_notes.AddItem('新建文本笔记');
  lb_notes.Items.Add('新建文本笔记');
end;

end.
