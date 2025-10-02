unit HOSxPPetshopCustomerEntryFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus, StdCtrls,
  cxButtons, JvExControls, JvNavigationPane, ExtCtrls, cxControls, cxContainer,
  cxEdit, cxGroupBox, cxTextEdit, cxDBEdit, DB, DBClient;

type
  THOSxPPetshopCustomerEntryForm = class(TForm)
    PanelTop: TPanel;
    PanelBottom: TPanel;
    PanelCenter: TPanel;
    JvNavPanelHeader1: TJvNavPanelHeader;
    cxButtonLog: TcxButton;
    cxButtonDelete: TcxButton;
    cxButtonClose: TcxButton;
    cxButtonSave: TcxButton;
    cxGroupBox1: TcxGroupBox;
    Label1: TLabel;
    Label3: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    CustomerCDS: TClientDataSet;
    CustomerDS: TDataSource;
    procedure FormShow(Sender: TObject);
    procedure cxButtonSaveClick(Sender: TObject);
    procedure cxButtonCloseClick(Sender: TObject);
    procedure cxButtonLogClick(Sender: TObject);
    procedure CustomerCDSBeforePost(DataSet: TDataSet);
    procedure cxButtonDeleteClick(Sender: TObject);
  private
    FCustomerID: Integer;
    procedure DoRefreshData;
    procedure DoSaveData;
    procedure DoDeleteData;
    procedure SetCustomerID(const Value: Integer);
    { Private declarations }
  public
    class procedure DoShowForm(CustomerListID: Integer);
    property CustomerID: Integer read FCustomerID write SetCustomerID;
    { Public declarations }
  end;

var
  HOSxPPetshopCustomerEntryForm: THOSxPPetshopCustomerEntryForm;

implementation

uses BMSApplicationUtil, HOSxPDMU, siauto;
{$R *.dfm}
{ THOSxPPetshopCustomerEntryForm }

procedure THOSxPPetshopCustomerEntryForm.CustomerCDSBeforePost
  (DataSet: TDataSet);
begin
  simain.LogDebug('CustomerCDSBeforePost');

  if CustomerCDS.State in [dsInsert] then
  begin
    CustomerCDS.FieldByName('petshop_customer_id').AsInteger := FCustomerID;
    CustomerCDS.FieldByName('petshop_customer_createdat').AsDateTime :=
      GetServerDateTime;
    CustomerCDS.FieldByName('petshop_customer_updatedat').AsDateTime :=
      GetServerDateTime
  end

  else if CustomerCDS.State in [dsEdit] then
  begin
    CustomerCDS.FieldByName('petshop_customer_updatedat').AsDateTime :=
      GetServerDateTime
  end;

end;

procedure THOSxPPetshopCustomerEntryForm.cxButtonCloseClick(Sender: TObject);
begin
  Close;
end;

procedure THOSxPPetshopCustomerEntryForm.cxButtonDeleteClick(Sender: TObject);
begin
  simain.LogDebug('Button Delete Click');

  // Confirm Delete
  if MessageDlg('Confirm Delete', mtconfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    DoDeleteData;
    Close;
  end;
end;

procedure THOSxPPetshopCustomerEntryForm.cxButtonLogClick(Sender: TObject);
begin
  simain.LogDebug('Button Log Click');
  SafeLoadPackage('HOSxPUserManagerPackage.bpl');
  ExecuteRTTIFunction
    ('HOSxPUserManagerLogViewerFormUnit.THOSxPUserManagerLogViewerForm',
    'DoShowForm', ['petshop_customers', IntToStr(FCustomerID)]);
end;

procedure THOSxPPetshopCustomerEntryForm.cxButtonSaveClick(Sender: TObject);
begin
  simain.LogDebug('ButtonSaveClick');
  DoSaveData;
  Close;
end;

procedure THOSxPPetshopCustomerEntryForm.DoDeleteData;
begin
  simain.LogDebug('DoDeleteData');
  if CustomerCDS.State in [dsEdit] then
  begin
    CustomerCDS.Cancel;
  end;

  if CustomerCDS.RecordCount > 0 then
  begin
    CustomerCDS.Delete;
  end;

  if CustomerCDS.ChangeCount > 0 then
  begin
    HOSxP_UpdateDelta_log(CustomerCDS,
      'SELECT * FROM petshop_customers WHERE petshop_customer_id = ' +
      IntToStr(FCustomerID), 'petshop_customers', IntToStr(FCustomerID), '');
  end;

end;

procedure THOSxPPetshopCustomerEntryForm.DoRefreshData;
begin
  simain.LogDebug('DoRefreshData');
  CustomerCDS.Data := HOSxP_GetDataSet
    ('SELECT * FROM petshop_customers WHERE petshop_customer_id = ' +
    IntToStr(FCustomerID));

  if CustomerCDS.RecordCount = 0 then
  begin
    CustomerCDS.Append; // Create New Customer
  end
  else
  begin
    CustomerCDS.Edit; // Update Customer
  end;

end;

procedure THOSxPPetshopCustomerEntryForm.DoSaveData;
begin
  simain.LogDebug('DoSaveData');
  if CustomerCDS.State in [dsInsert, dsEdit] then
  begin
    CustomerCDS.Post;
  end;

  // Save Data to Database
  if CustomerCDS.ChangeCount > 0 then
  begin
    HOSxP_UpdateDelta_log(CustomerCDS, 'SELECT * FROM petshop_customers WHERE '
      + 'petshop_customer_id = ' + IntToStr(FCustomerID), 'petshop_customers',
      IntToStr(FCustomerID), '');
  end;

end;

class procedure THOSxPPetshopCustomerEntryForm.DoShowForm(CustomerListID
  : Integer);
begin
  simain.LogDebug('DoShowForm');
  HOSxPPetshopCustomerEntryForm := THOSxPPetshopCustomerEntryForm.Create
    (Application);

  try
    HOSxPPetshopCustomerEntryForm.CustomerID := CustomerListID;
    HOSxPPetshopCustomerEntryForm.ShowModal;
  finally
    HOSxPPetshopCustomerEntryForm.Free;
  end;

end;

procedure THOSxPPetshopCustomerEntryForm.FormShow(Sender: TObject);
begin
  simain.LogDebug('FormShow');
  if CustomerCDS.State in [dsInsert] then
  begin
    cxButtonDelete.Enabled := false;
  end;

end;

procedure THOSxPPetshopCustomerEntryForm.SetCustomerID(const Value: Integer);
begin
  simain.LogDebug('SetCustomerID');
  FCustomerID := Value;

  if FCustomerID = 0 then
  begin
    repeat
      FCustomerID := GetSerialNumber('petshop_customer_id')
    until GetSQLData
      ('SELECT COUNT(*) FROM petshop_customers WHERE petshop_customer_id = ' +
      IntToStr(FCustomerID)) = 0;
  end;
  DoRefreshData;
end;

end.
