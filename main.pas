unit main;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, Menus, ComCtrls,
  ExtCtrls, Grids, StdCtrls, BCPanel, JvDBLookupTreeView, JvDBLookup, JvPanel,
  JvXPButtons, JvPageList, JvTabBar, JvTabBarXPPainter, JvNavigationPane,
  JvNotebookPageList, JvOfficeColorPanel, JvGradientHeaderPanel;

type

  { Tform_main }

  Tform_main = class(TForm)
    JvDBLookupList1: TJvDBLookupList;
    JvDBLookupTreeView1: TJvDBLookupTreeView;
    JvModernTabBarPainter1: TJvModernTabBarPainter;
    btn_new_note: TJvNavPanelButton;
    JvPageList1: TJvPageList;
    JvPanel1: TJvPanel;
    JvPanel2: TJvPanel;
    JvTabBar1: TJvTabBar;
    MenuItem10: TMenuItem;
    MenuItem11: TMenuItem;
    MenuItem8: TMenuItem;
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
    Separator2: TMenuItem;
    Separator1: TMenuItem;
    menu_main: TMainMenu;
    Splitter1: TSplitter;
    Splitter2: TSplitter;
    status_bar: TStatusBar;
    procedure mn_exitClick(Sender: TObject);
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

end.

