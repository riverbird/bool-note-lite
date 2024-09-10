unit main;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, Menus, ComCtrls,
  ExtCtrls, StdCtrls, LazHelpHTML, RTTICtrls, SynEdit, BCListBox, RichView,
  RVStyle, RichMemo, JvPanel, DB, JvXPCore, JvXPBar, JvPageList, JvTabBar,
  JvTabBarXPPainter, JvNavigationPane, Types, fpjsondataset, SQLDB, SQLite3Conn,
  LCLType, ATListbox;

type
  TDataRecord = record
    ID: integer;
    ParentID: integer;
    Text: string;
  end;

type

  { Tform_main }

  Tform_main = class(TForm)
    image_list: TImageList;
    JvModernTabBarPainter1: TJvModernTabBarPainter;
    btn_new_note: TJvNavPanelButton;
    JvNavPaneStyleManager1: TJvNavPaneStyleManager;
    mn_notebook_delete: TMenuItem;
    mn_notebook_refresh: TMenuItem;
    Separator4: TMenuItem;
    mn_notebook_new: TMenuItem;
    mn_notebook_rename: TMenuItem;
    Separator3: TMenuItem;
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
    menu_notebook: TPopupMenu;
    RVStyle1: TRVStyle;
    Separator2: TMenuItem;
    Separator1: TMenuItem;
    menu_main: TMainMenu;
    Splitter1: TSplitter;
    Splitter2: TSplitter;
    sqlite3_connection: TSQLite3Connection;
    sql_query_note: TSQLQuery;
    sql_transaction: TSQLTransaction;
    sql_query_notebook: TSQLQuery;
    status_bar: TStatusBar;
    tv_notebook: TTreeView;
    procedure FormClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure lb_notesDrawItem(Control: TWinControl; Index: integer;
      ARect: TRect; State: TOwnerDrawState);
    procedure mn_exitClick(Sender: TObject);
    procedure mn_new_code_noteClick(Sender: TObject);
    procedure mn_new_rich_noteClick(Sender: TObject);
    procedure mn_new_text_noteClick(Sender: TObject);
    procedure mn_notebook_deleteClick(Sender: TObject);
    procedure mn_notebook_newClick(Sender: TObject);
    procedure mn_notebook_refreshClick(Sender: TObject);
    procedure mn_notebook_renameClick(Sender: TObject);
    procedure nav_tab_barTabClosing(Sender: TObject; Item: TJvTabBarItem;
      var AllowClose: boolean);
    procedure tv_notebookCustomDraw(Sender: TCustomTreeView;
      const ARect: TRect; var DefaultDraw: boolean);
  private
    procedure RefreshNotebook;

    procedure CreateNotebook;
    procedure RenameNotebook;
    procedure DeleteNotebook;

    procedure SaveNote;
  public

  end;

var
  form_main: Tform_main;

implementation

{$R *.lfm}

{ Tform_main }

procedure Tform_main.RefreshNotebook;
var
  sql: string;
  ANode, ParentNode: TTreeNode;
begin
  sql := 'WITH RecursiveNotebook AS (' + ' SELECT id, parent, name ' +
    ' FROM notebook ' + ' WHERE parent IS NULL ' + ' UNION ALL ' +
    ' SELECT c.id, c.parent, c.name ' + ' FROM notebook c ' +
    ' INNER JOIN RecursiveNotebook rc ON c.parent = rc.id ' +
    ') SELECT * FROM RecursiveNotebook;';
  sql_query_notebook.Close;
  sql_query_notebook.SQL.Text := sql;
  sql_query_notebook.Open;


  tv_notebook.Items.Clear;
  while not sql_query_notebook.EOF do
  begin
    if sql_query_notebook.FieldByName('parent').IsNull then
      ParentNode := nil
    else
      ParentNode := tv_notebook.Items.FindNodeWithData(
        Pointer(sql_query_notebook.FieldByName('parent').AsInteger));

    ANode := tv_notebook.Items.AddChild(ParentNode,
      sql_query_notebook.FieldByName('name').AsString);
    ANode.Data := Pointer(sql_query_notebook.FieldByName('id').AsInteger);
    ANode.ImageIndex := 0;
    sql_query_notebook.Next;
  end;
end;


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

procedure Tform_main.FormShow(Sender: TObject);
var
  app_path: string;
begin
  self.Width := Round(Screen.Width * 3 / 4);
  self.Height := Round(Screen.Height * 3 / 4);

  app_path := ExtractFilePath(ParamStr(0));
  sqlite3_connection.DatabaseName := Format('%s/data/note.db', [app_path]);
  sqlite3_connection.Connected := True;

  self.RefreshNotebook;
end;

procedure Tform_main.FormClick(Sender: TObject);
begin
  sqlite3_connection.Connected := False;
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
  edit_title: TEdit;
  edit_text: TMemo;

  new_tabbar: TJvTabBarItem;
  new_page: TJvCustomPage;
begin
  new_tabbar := self.nav_tab_bar.AddTab('新建文本笔记');
  new_page := self.nav_page_list.Pages[new_tabbar.Index];

  edit_title := TEdit.Create(new_page);
  edit_title.Name := 'edit_title';
  edit_title.Text := '新建文本笔记';
  edit_title.Parent := new_page;
  edit_title.Align := alTop;

  edit_text := TMemo.Create(new_page);
  edit_text.Name := 'edit_text';
  edit_text.Parent := new_page;
  edit_text.Align := alClient;

  self.nav_page_list.ActivePageIndex := new_page.PageIndex;
  lb_notes.Items.Add('新建文本笔记');
end;

procedure Tform_main.mn_notebook_deleteClick(Sender: TObject);
begin
  self.DeleteNotebook;
end;

procedure Tform_main.DeleteNotebook;
var
  selected_node: TTreeNode;
  node_id: integer;
  sql_query: TSQLQuery;
begin
  selected_node := tv_notebook.Selected;
  if selected_node = nil then
    exit;
  node_id := integer(selected_node.Data);
  sql_query := TSQLQuery.Create(nil);
  try
    sql_query.SQLConnection := sqlite3_connection;
    sql_query.SQL.Text := Format('delete from notebook where id = %d;', [node_id]);
    sql_query.ExecSQL;
    sql_transaction.Commit;
  finally
    sql_query.Close;
    sql_query.Free;
  end;
  self.RefreshNotebook;
end;

procedure Tform_main.mn_notebook_newClick(Sender: TObject);
begin
  self.CreateNotebook;
end;

procedure Tform_main.CreateNotebook;
var
  selected_node: TTreeNode;
  node_id: integer;
  notebook_name: string;
  sql: string;
  sql_query_insert: TSQLQuery;
begin
  selected_node := tv_notebook.Selected;
  notebook_name := InputBox('新建笔记本', '请输入笔记本名称：', '');
  if notebook_name = '' then
    exit;
  try
    sql_query_insert := TSQLQuery.Create(nil);
    sql_query_insert.SQLConnection := sqlite3_connection;

    if selected_node <> nil then
    begin
      node_id := integer(selected_node.Data);
      sql := 'insert into notebook (name, parent) values(:value1, :value2);';
      sql_query_insert.SQL.Text := sql;
      sql_query_insert.ParamByName('value1').AsString := notebook_name;
      sql_query_insert.ParamByName('value2').AsInteger := node_id;
    end
    else
    begin
      sql := Format('insert into notebook (name, parent) values ("%s", null);',
        [notebook_name]);
      sql_query_insert.SQL.Text := sql;
    end;
    sql_query_insert.ExecSQL;
    sql_transaction.Commit;
  except
    on E: Exception do
    begin
      sql_transaction.Rollback;
      ShowMessage(Format('新建笔记本发生错误:%s', [E.Message]));
    end;
  end;

  sql_query_insert.Close;
  sql_query_insert.Free;

  self.RefreshNotebook;

end;

procedure Tform_main.SaveNote;
begin

end;

procedure Tform_main.mn_notebook_refreshClick(Sender: TObject);
begin
  self.RefreshNotebook;
end;

procedure Tform_main.mn_notebook_renameClick(Sender: TObject);
begin
  self.RenameNotebook;
end;

procedure Tform_main.RenameNotebook;
var
  selected_node: TTreeNode;
  node_id: integer;
  sql_query: TSQLQuery;
  sql: string;
  new_name: string;
begin
  selected_node := tv_notebook.Selected;
  if selected_node = nil then
    exit;
  node_id := integer(selected_node.Data);
  new_name := InputBox('笔记本重命名：', '请输入新的笔记本名称：',
    selected_node.Text);
  if new_name = '' then
    exit;
  sql_query := TSQLQuery.Create(nil);
  try
    sql_query.SQLConnection := sqlite3_connection;
    sql := Format('update notebook set name = "%s" where id = %d;',
      [new_name, node_id]);
    sql_query.SQL.Text := sql;
    sql_query.ExecSQL;
    sql_transaction.Commit;
  finally
    sql_query.Close;
    sql_query.Free;
  end;
  self.RefreshNotebook;
end;

procedure Tform_main.nav_tab_barTabClosing(Sender: TObject;
  Item: TJvTabBarItem; var AllowClose: boolean);
var
  edit_title: TEdit;
  edit_text: TMemo;
  str_title, str_content: string;
begin
  edit_title := nav_page_list.Pages[Item.Index].findcomponent('edit_title') as TEdit;
  edit_text := nav_page_list.Pages[Item.Index].findcomponent('edit_text') as TMemo;
  str_title := edit_title.Text;
  str_content := edit_text.Lines.Text;
end;

procedure Tform_main.tv_notebookCustomDraw(Sender: TCustomTreeView;
  const ARect: TRect; var DefaultDraw: boolean);
var
  img_rect: TRect;
  back_image: TPortableNetworkGraphic;
  app_path: string;
begin
  img_rect := ARect;
  app_path := ExtractFilePath(ParamStr(0));
  app_path := Format('%simages\blur_background.png', [app_path]);
  try
    back_image := TPortableNetworkGraphic.Create;
    back_image.LoadFromFile(app_path);
    Sender.Canvas.StretchDraw(img_rect, back_image);
  except
    on E: Exception do
    begin
      ShowMessage(Format(
        '加载笔记本背景栏失败，请确定文件是否存在？', [E.Message]));
    end;
  end;
end;

end.
