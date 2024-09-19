unit notebook_property;

{$mode ObjFPC}{$H+}

interface

uses
    Classes, SysUtils, SQLDB, Forms, Controls, Graphics, Dialogs, StdCtrls,
    ComCtrls, ButtonPanel, ATGroups, TreeFilterEdit, RTTICtrls;

type

    { Tform_notebook_property }

    Tform_notebook_property = class(TForm)
        ButtonPanel1: TButtonPanel;
        edit_name: TEdit;
        GroupBox1: TGroupBox;
        GroupBox2: TGroupBox;
        sql_query_notebook: TSQLQuery;
        tv_notebook: TTreeView;
        procedure CancelButtonClick(Sender: TObject);
        procedure FormShow(Sender: TObject);
        procedure OKButtonClick(Sender: TObject);
    private
       procedure RefreshNotebook;
    public

    end;

var
    form_notebook_property: Tform_notebook_property;

implementation

{$R *.lfm}

{ Tform_notebook_property }

procedure Tform_notebook_property.RefreshNotebook;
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

procedure Tform_notebook_property.OKButtonClick(Sender: TObject);
begin
    ModalResult := mrOk;
end;

procedure Tform_notebook_property.CancelButtonClick(Sender: TObject);
begin
    ModalResult := mrCancel;
end;

procedure Tform_notebook_property.FormShow(Sender: TObject);
begin
    self.RefreshNotebook;
end;

end.

