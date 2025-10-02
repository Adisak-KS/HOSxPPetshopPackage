unit HOSxPPetshopEmployeeEntryFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus, cxControls,
  cxContainer, cxEdit, JvExControls, JvNavigationPane, cxTextEdit, cxDBEdit,
  StdCtrls, cxGroupBox, cxButtons, ExtCtrls, DB, DBClient;

type
  THOSxPPetshopEmployeeEntryForm = class(TForm)
    EmployeeCDS: TClientDataSet;
    PanelBottom: TPanel;
    cxButtonDelete: TcxButton;
    cxButtonClose: TcxButton;
    cxButtonSave: TcxButton;
    PanelCenter: TPanel;
    cxGroupBox1: TcxGroupBox;
    Label1: TLabel;
    Label3: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    PanelTop: TPanel;
    JvNavPanelHeader1: TJvNavPanelHeader;
    cxButtonLog: TcxButton;
    EmployeeDS: TDataSource;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxButtonCloseClick(Sender: TObject);
    procedure cxButtonSaveClick(Sender: TObject);
    procedure cxButtonDeleteClick(Sender: TObject);
    procedure cxButtonLogClick(Sender: TObject);
    procedure EmployeeCDSBeforePost(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
  private
    FEmployeeID: Integer;
    procedure DoRefreshData;
    procedure DoSaveData;
    procedure DoDeleteData;
    procedure SetEmployeeID(Value: Integer);
    { Private declarations }
  public
    class procedure DoShowForm(EmployeeListID: Integer);
    property EmployeeID: Integer read FEmployeeID write SetEmployeeID;
    { Public declarations }
  end;

var
  HOSxPPetshopEmployeeEntryForm: THOSxPPetshopEmployeeEntryForm;

implementation

uses BMSApplicationUtil, HOSxPDMU, siauto;
{$R *.dfm}

procedure THOSxPPetshopEmployeeEntryForm.cxButtonCloseClick(Sender: TObject);
begin
  Close;
end;

procedure THOSxPPetshopEmployeeEntryForm.cxButtonDeleteClick(Sender: TObject);
begin
  simain.LogDebug('Button Delete Click');

  // Confirm Delete
  if MessageDlg('Confirm Delete', mtconfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    DoDeleteData;
    Close;
  end;
end;

procedure THOSxPPetshopEmployeeEntryForm.cxButtonLogClick(Sender: TObject);
begin
  simain.LogDebug('Button Log Click');
  SafeLoadPackage('HOSxPUserManagerPackage.bpl');
  ExecuteRTTIFunction
    ('HOSxPUserManagerLogViewerFormUnit.THOSxPUserManagerLogViewerForm',
    'DoShowForm', ['petshop_employees', IntToStr(FEmployeeID)]);
end;

procedure THOSxPPetshopEmployeeEntryForm.cxButtonSaveClick(Sender: TObject);
begin
  DoSaveData;
  Close;
end;

procedure THOSxPPetshopEmployeeEntryForm.DoDeleteData;
begin
  simain.LogDebug('Do Delete Data');

  if EmployeeCDS.State in [dsEdit] then
  begin
    EmployeeCDS.Cancel;
  end;

  if EmployeeCDS.RecordCount > 0 then
  begin
    EmployeeCDS.Delete;
  end;

  if EmployeeCDS.ChangeCount > 0 then
  begin
    HOSxP_UpdateDelta_log(EmployeeCDS,
      'SELECT * FROM petshop_employees WHERE petshop_employee_id = ' +
      IntToStr(FEmployeeID), 'petshop_employees', IntToStr(FEmployeeID), '');
  end;
end;

procedure THOSxPPetshopEmployeeEntryForm.DoRefreshData;
begin
  simain.LogDebug('Do Refresh Data');

  EmployeeCDS.Data := HOSxP_GetDataSet('SELECT * FROM petshop_employees WHERE '
    + 'petshop_employee_id = ' + IntToStr(FEmployeeID));

  if EmployeeCDS.RecordCount = 0 then
  begin
    EmployeeCDS.Append;
  end
  else
  begin
    EmployeeCDS.Edit;
  end;

end;

procedure THOSxPPetshopEmployeeEntryForm.DoSaveData;
begin
  simain.LogDebug('DoSaveData');

  if EmployeeCDS.State in [dsInsert, dsEdit] then
  begin
    EmployeeCDS.Post;
  end;

  if EmployeeCDS.ChangeCount > 0 then
  begin
    HOSxP_UpdateDelta_log(EmployeeCDS, 'SELECT * FROM petshop_employees WHERE '
      + 'petshop_employee_id = ' + IntToStr(FEmployeeID), 'petshop_employees',
      IntToStr(FEmployeeID), '');
  end;

end;

class procedure THOSxPPetshopEmployeeEntryForm.DoShowForm(EmployeeListID
  : Integer);
begin
  simain.LogDebug('DoShowForm');
  HOSxPPetshopEmployeeEntryForm := THOSxPPetshopEmployeeEntryForm.Create
    (Application);
  try
    HOSxPPetshopEmployeeEntryForm.EmployeeID := EmployeeListID;
    HOSxPPetshopEmployeeEntryForm.ShowModal;
  finally
    HOSxPPetshopEmployeeEntryForm.Free;
  end;
end;

procedure THOSxPPetshopEmployeeEntryForm.EmployeeCDSBeforePost
  (DataSet: TDataSet);
begin
  simain.LogDebug('EmployeeCDSBeforePost');

  if EmployeeCDS.State in [dsInsert] then
  begin
    EmployeeCDS.FieldByName('petshop_employee_id').AsInteger := FEmployeeID;
    EmployeeCDS.FieldByName('petshop_employee_createdat').AsDateTime :=
      GetServerDateTime;
    EmployeeCDS.FieldByName('petshop_employee_updatedat').AsDateTime :=
      GetServerDateTime;
  end;

  if EmployeeCDS.State in [dsEdit] then
  begin
    EmployeeCDS.FieldByName('petshop_employee_updatedat').AsDateTime :=
      GetServerDateTime;
  end;

end;

procedure THOSxPPetshopEmployeeEntryForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure THOSxPPetshopEmployeeEntryForm.FormShow(Sender: TObject);
begin
  if EmployeeCDS.State in [dsInsert] then
  begin
    cxButtonDelete.Enabled := false;
  end;
end;

procedure THOSxPPetshopEmployeeEntryForm.SetEmployeeID(Value: Integer);
begin
  simain.LogDebug('SetEmployeeID');

  FEmployeeID := Value;

  if FEmployeeID = 0 then
  begin
    repeat
      FEmployeeID := GetSerialNumber('petshop_employee_id');
    until GetSQLData
      ('SELECT COUNT(*) FROM petshop_employees WHERE petshop_employee_id = ' +
      IntToStr(FEmployeeID)) = 0;
  end;
  DoRefreshData;
end;

end.
