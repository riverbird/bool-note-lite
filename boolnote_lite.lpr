program boolnote_lite;

{$mode objfpc}{$H+}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  {$IFDEF HASAMIGA}
  athreads,
  {$ENDIF}
  Interfaces, // this includes the LCL widgetset
  Forms, main, FrameViewer09, lazrichview, runtimetypeinfocontrols, about,
notebook, code_note, options
  { you can add units after this };

{$R *.res}

begin
  RequireDerivedFormResource:=True;
    Application.Scaled:=True;
  Application.Initialize;
  Application.CreateForm(Tform_main, form_main);
  Application.CreateForm(Tform_about, form_about);
  Application.CreateForm(Tform_notebook, form_notebook);
    Application.CreateForm(Tform_options, form_options);
  Application.Run;
end.

