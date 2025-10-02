unit HOSxPPetshopProductTypeEntryFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxDBEdit, cxLabel, cxGroupBox,
  StdCtrls, cxButtons, JvExControls, JvNavigationPane, DB, DBClient;

type
  THOSxPPetshopProductTypeEntryForm = class(TForm)
    PanelTop: TPanel;
    PanelBottom: TPanel;
    PanelCenter: TPanel;
    JvNavPanelHeader1: TJvNavPanelHeader;
    cxButton1: TcxButton;
    cxButtonDelete: TcxButton;
    cxButtonClose: TcxButton;
    cxButtonSave: TcxButton;
    cxGroupBox1: TcxGroupBox;
    cxLabel1: TcxLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    ProductTypeCDS: TClientDataSet;
    ProductTypeDS: TDataSource;
    procedure FormShow(Sender: TObject);
    procedure cxButtonCloseClick(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure ProductTypeCDSBeforePost(DataSet: TDataSet);
    procedure cxButtonSaveClick(Sender: TObject);
    procedure cxButtonDeleteClick(Sender: TObject);
  private
    FProductTypeID: Integer;
    procedure DoRefreshData;
    procedure DoSaveData;
    procedure DoDeleteData;
    procedure SetProductTypeID(const Value: Integer);
    { Private declarations }
  public
    class procedure DoShowForm(ProductTypeListID: Integer);
    property ProductTypeID: Integer read FProductTypeID write SetProductTypeID;
    { Public declarations }
  end;

var
  HOSxPPetshopProductTypeEntryForm: THOSxPPetshopProductTypeEntryForm;

implementation

uses BMSApplicationUtil, HOSxPDMU, SiAuto;
{$R *.dfm}

procedure THOSxPPetshopProductTypeEntryForm.cxButton1Click(Sender: TObject);
begin
  simain.LogDebug('Button Log Click');
  SafeLoadPackage('HOSxPUserManagerPackage.bpl');
  ExecuteRTTIFunction
    ('HOSxPUserManagerLogViewerFormUnit.THOSxPUserManagerLogViewerForm',
    'DoShowForm', ['petshop_product_types', IntToStr(FProductTypeID)]);
end;

procedure THOSxPPetshopProductTypeEntryForm.cxButtonCloseClick(Sender: TObject);
begin
  Close;
end;

procedure THOSxPPetshopProductTypeEntryForm.cxButtonDeleteClick
  (Sender: TObject);
begin
  // Confirm Delete
  simain.LogDebug('Button Delete Click');
  if MessageDlg('Confirm Delete', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    DoDeleteData;
    Close;
  end;

end;

procedure THOSxPPetshopProductTypeEntryForm.cxButtonSaveClick(Sender: TObject);
begin
  DoSaveData;
  Close;
end;

procedure THOSxPPetshopProductTypeEntryForm.DoDeleteData;
begin
  if ProductTypeCDS.State in [dsEdit] then
  begin
    ProductTypeCDS.Cancel
  end;

  // Delete Memmory
  if ProductTypeCDS.RecordCount > 0 then
  begin
    ProductTypeCDS.Delete;
  end;

  // Delete Database
  if ProductTypeCDS.ChangeCount > 0 then
  begin
    HOSxP_UpdateDelta_log(ProductTypeCDS,
      'SELECT * FROM petshop_product_types WHERE petshop_product_type_id = ' +
      IntToStr(FProductTypeID), 'petshop_product_types',
      IntToStr(FProductTypeID), '');
  end;

end;

procedure THOSxPPetshopProductTypeEntryForm.DoRefreshData;
begin
  simain.LogDebug('DoRefreshData');

  ProductTypeCDS.Data := HOSxP_GetDataSet
    ('SELECT * FROM petshop_product_types WHERE ' + 'petshop_product_type_id = '
    + IntToStr(FProductTypeID));

  if ProductTypeCDS.RecordCount = 0 then
  begin
    ProductTypeCDS.Append;
  end
  else
  begin
    ProductTypeCDS.Edit;
  end;

end;

procedure THOSxPPetshopProductTypeEntryForm.DoSaveData;
begin
  simain.LogDebug('Do Save Data');

  if ProductTypeCDS.State in [dsInsert, dsEdit] then
  begin
    ProductTypeCDS.Post;
  end;

  if ProductTypeCDS.ChangeCount > 0 then
  begin
    HOSxP_UpdateDelta_log(ProductTypeCDS,
      'SELECT * FROM petshop_product_types WHERE petshop_product_type_id = ' +
      IntToStr(FProductTypeID), 'petshop_product_types',
      IntToStr(FProductTypeID), '');

    ProductTypeCDS.MergeChangeLog;
  end;

end;

class procedure THOSxPPetshopProductTypeEntryForm.DoShowForm(ProductTypeListID
  : Integer);
begin
  HOSxPPetshopProductTypeEntryForm := THOSxPPetshopProductTypeEntryForm.Create
    (Application);
  try
    HOSxPPetshopProductTypeEntryForm.ProductTypeID := ProductTypeListID;
    HOSxPPetshopProductTypeEntryForm.ShowModal;
  finally
    HOSxPPetshopProductTypeEntryForm.Free;
  end;
end;

procedure THOSxPPetshopProductTypeEntryForm.FormShow(Sender: TObject);
begin
  simain.LogDebug('Form Show');
  if ProductTypeCDS.State in [dsInsert] then
  begin
    cxButtonDelete.Enabled := false;
  end;
end;

procedure THOSxPPetshopProductTypeEntryForm.ProductTypeCDSBeforePost
  (DataSet: TDataSet);
begin
  if ProductTypeCDS.State in [dsInsert] then
  begin
    ProductTypeCDS.FieldByName('petshop_product_type_id').AsInteger :=
      FProductTypeID;
    ProductTypeCDS.FieldByName('petshop_product_type_createdat').AsDateTime :=
      GetServerDateTime;
    ProductTypeCDS.FieldByName('petshop_product_type_updatedat').AsDateTime :=
      GetServerDateTime;
  end;

  if ProductTypeCDS.State in [dsEdit] then
  begin
    ProductTypeCDS.FieldByName('petshop_product_type_updatedat').AsDateTime :=
      GetServerDateTime;
  end;

end;

procedure THOSxPPetshopProductTypeEntryForm.SetProductTypeID
  (const Value: Integer);
begin
  FProductTypeID := Value;

  if FProductTypeID = 0 then
  begin
    repeat
      FProductTypeID := GetSerialNumber('petshop_product_type_id');
    until GetSQLData
      ('SELECT COUNT(*) FROM petshop_product_types WHERE petshop_product_type_id = '
      + IntToStr(FProductTypeID)) = 0;
  end;
  DoRefreshData;
end;

end.
