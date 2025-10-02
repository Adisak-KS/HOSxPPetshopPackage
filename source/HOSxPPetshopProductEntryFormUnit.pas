unit HOSxPPetshopProductEntryFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus, StdCtrls,
  cxButtons, JvExControls, JvNavigationPane, ExtCtrls, cxControls, cxContainer,
  cxEdit, DBCtrls, cxTextEdit, cxDBEdit, cxLabel, cxGroupBox, DB, DBClient,
  cxMaskEdit, cxSpinEdit, cxCurrencyEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox;

type
  THOSxPPetshopProductEntryForm = class(TForm)
    PanelTop: TPanel;
    PanelBottom: TPanel;
    PanelCenter: TPanel;
    JvNavPanelHeader1: TJvNavPanelHeader;
    cxButtonLog: TcxButton;
    cxButtonDelete: TcxButton;
    cxButtonClose: TcxButton;
    cxButtonSave: TcxButton;
    cxGroupBox1: TcxGroupBox;
    cxLabel1: TcxLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    cxDBSpinEdit1: TcxDBSpinEdit;
    ProductTypeDS: TDataSource;
    ProductTypeCDS: TClientDataSet;
    ProductCDS: TClientDataSet;
    ProductDS: TDataSource;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    procedure FormCreate(Sender: TObject);
    procedure ProductCDSBeforePost(DataSet: TDataSet);
    procedure cxButtonCloseClick(Sender: TObject);
    procedure cxButtonSaveClick(Sender: TObject);
    procedure cxButtonDeleteClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxButtonLogClick(Sender: TObject);
  private
    FProductID: Integer;
    procedure DoRefreshData;
    procedure DoSaveData;
    procedure DoDeleteData;
    procedure SetProductID(const Value: Integer);
    { Private declarations }
  public
    class procedure DoShowForm(ProdictListID: Integer);
    property ProductID: Integer read FProductID write SetProductID;
    { Public declarations }
  end;

var
  HOSxPPetshopProductEntryForm: THOSxPPetshopProductEntryForm;

implementation

uses BMSApplicationUtil, HOSxPDMU, SiAuto;
{$R *.dfm}

procedure THOSxPPetshopProductEntryForm.cxButtonDeleteClick(Sender: TObject);
begin
  simain.LogDebug('Button Delete Click');

  if MessageDlg('Confirm Delete', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    DoDeleteData;
    Close;
  end;

end;

procedure THOSxPPetshopProductEntryForm.cxButtonLogClick(Sender: TObject);
begin
  SafeLoadPackage('HOSxPUserManagerPackage.bpl');
  ExecuteRTTIFunction
    ('HOSxPUserManagerLogViewerFormUnit.THOSxPUserManagerLogViewerForm',
    'DoShowForm', ['petshop_products', IntToStr(FProductID)]);
end;

procedure THOSxPPetshopProductEntryForm.cxButtonCloseClick(Sender: TObject);
begin
  Close;
end;

procedure THOSxPPetshopProductEntryForm.cxButtonSaveClick(Sender: TObject);
begin
  DoSaveData;
  Close;
end;

procedure THOSxPPetshopProductEntryForm.DoDeleteData;
begin
  if ProductCDS.State in [dsEdit] then
  begin
    ProductCDS.Cancel;
  end;

  if ProductCDS.RecordCount > 0 then
  begin
    ProductCDS.Delete;
  end;

  if ProductCDS.ChangeCount > 0 then
  begin
    HOSxP_UpdateDelta_log(ProductCDS,
      'SELECT * FROM petshop_products WHERE  petshop_product_id =' +
      IntToStr(FProductID), 'petshop_products', IntToStr(FProductID), '');
  end;

end;

procedure THOSxPPetshopProductEntryForm.DoRefreshData;
begin
  simain.LogDebug('DoRefreshData');
  ProductCDS.Data := HOSxP_GetDataSet
    ('SELECT * FROM petshop_products WHERE petshop_product_id = ' +
    IntToStr(FProductID));

  if ProductCDS.RecordCount = 0 then
  begin
    ProductCDS.Append;
  end
  else
  begin
    ProductCDS.Edit;
  end;

end;

procedure THOSxPPetshopProductEntryForm.DoSaveData;
begin
  if ProductCDS.State in [dsInsert, dsEdit] then
  begin
    ProductCDS.Post;
  end;

  if ProductCDS.ChangeCount > 0 then
  begin
    HOSxP_UpdateDelta_log(ProductCDS,
      'SELECT * FROM petshop_products WHERE petshop_product_id = ' +
      IntToStr(FProductID), 'petshop_products', IntToStr(FProductID), '');
  end;

end;

class procedure THOSxPPetshopProductEntryForm.DoShowForm(ProdictListID
  : Integer);
begin
  simain.LogDebug('DoShowForm');

  HOSxPPetshopProductEntryForm := THOSxPPetshopProductEntryForm.Create
    (Application);
  try
    HOSxPPetshopProductEntryForm.ProductID := ProdictListID;
    HOSxPPetshopProductEntryForm.ShowModal;
  finally
    HOSxPPetshopProductEntryForm.Free;
  end;
end;

procedure THOSxPPetshopProductEntryForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure THOSxPPetshopProductEntryForm.FormCreate(Sender: TObject);
begin
  ProductTypeCDS.Data := HOSxP_GetDataSet
    ('SELECT petshop_product_type_id, petshop_product_type_name FROM petshop_product_types');

  // ป้องกันจำนวนติดลบ
  cxDBSpinEdit1.Properties.MinValue := 0;

end;

procedure THOSxPPetshopProductEntryForm.FormShow(Sender: TObject);
begin
  simain.LogDebug('FormShow');
  if ProductCDS.State in [dsInsert] then
  begin
    cxButtonDelete.Enabled := false;
  end;

end;

procedure THOSxPPetshopProductEntryForm.ProductCDSBeforePost(DataSet: TDataSet);
begin

  if ProductCDS.FieldByName('petshop_product_type_id').IsNull then
  begin
    MessageDlg('Please Select Product type!', mtWarning, [mbOK], 0);
    Abort;
  end;

  if Trim(ProductCDS.FieldByName('petshop_product_name').AsString) = '' then
  begin
    MessageDlg('Please Select Product', mtWarning, [mbOK], 0);
    Abort;
  end;

  if ProductCDS.FieldByName('petshop_product_price').AsFloat <= 0 then
  begin
    MessageDlg('Price not valid', mtWarning, [mbOK], 0);
    Abort;
  end;

  if ProductCDS.FieldByName('petshop_product_qty').AsInteger < 0 then
  begin
    MessageDlg('Quantity not valid', mtWarning, [mbOK], 0);
    Abort;
  end;

  if ProductCDS.State in [dsInsert] then
    ProductCDS.FieldByName('petshop_product_id').AsInteger := FProductID;
  ProductCDS.FieldByName('petshop_product_createdat').AsDateTime :=
    GetServerDateTime;
  ProductCDS.FieldByName('petshop_product_updatedat').AsDateTime :=
    GetServerDateTime;

  if ProductCDS.State in [dsEdit] then
    ProductCDS.FieldByName('petshop_product_updatedat').AsDateTime :=
      GetServerDateTime;

end;

procedure THOSxPPetshopProductEntryForm.SetProductID;
begin
  simain.LogDebug('SetProductID');
  FProductID := Value;

  if FProductID = 0 then
  begin
    repeat
      FProductID := GetSerialNumber('petshop_product_id');
    until GetSQLData
      ('SELECT COUNT(*) FROM petshop_products WHERE petshop_product_id = ' +
      IntToStr(FProductID)) = 0;
  end;
  DoRefreshData;
end;

end.
