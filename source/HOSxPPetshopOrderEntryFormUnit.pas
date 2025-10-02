unit HOSxPPetshopOrderEntryFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus,
  cxControls, cxContainer, cxEdit, cxLabel, cxGroupBox, StdCtrls, cxButtons,
  JvExControls, JvNavigationPane, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, DB,
  cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxDBEdit, cxTextEdit,
  cxMaskEdit, cxCalendar, DBClient, cxCurrencyEdit, cxSpinEdit, cxCheckBox,
  ppProd, ppClass, ppReport, ppComm, ppRelatv, ppDB, ppDBPipe, ppCtrls,
  ppPrnabl, ppBands, ppCache, ppDesignLayer, ppParameter;

type
  THOSxPPetshopOrderEntryForm = class(TForm)
    PanelTop: TPanel;
    PanelBottom: TPanel;
    PanelCenter: TPanel;
    JvNavPanelHeader1: TJvNavPanelHeader;
    cxButtonLog: TcxButton;
    cxButtonClose: TcxButton;
    cxButtonExcel: TcxButton;
    cxButtonDelete: TcxButton;
    cxButtonAdd: TcxButton;
    cxGroupBox2: TcxGroupBox;
    cxGroupBox1: TcxGroupBox;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    cxDBLookupComboBox2: TcxDBLookupComboBox;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    cxGrid1DBTableView1Column6: TcxGridDBColumn;
    OrderCDS: TClientDataSet;
    OrderDS: TDataSource;
    EmployeeCDS: TClientDataSet;
    EmployeeDS: TDataSource;
    CustomerCDS: TClientDataSet;
    CustomerDS: TDataSource;
    OrderDetailCDS: TClientDataSet;
    OrderDetailDS: TDataSource;
    ProductCDS: TClientDataSet;
    ProductDS: TDataSource;
    ProductTypeCDS: TClientDataSet;
    ProductTypeDS: TDataSource;
    ProductLookupCDS: TClientDataSet;
    ProductLookupDS: TDataSource;
    cxCheckBox1: TcxCheckBox;
    PrintCDS: TClientDataSet;
    PrintDS: TDataSource;
    ppDBPipeline1: TppDBPipeline;
    ppReport1: TppReport;
    ppParameterList1: TppParameterList;
    ppDesignLayers1: TppDesignLayers;
    ppDesignLayer1: TppDesignLayer;
    ppHeaderBand1: TppHeaderBand;
    ppDetailBand1: TppDetailBand;
    ppFooterBand1: TppFooterBand;
    ppLabel1: TppLabel;
    ppLabel2: TppLabel;
    ppLabel3: TppLabel;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppLine1: TppLine;
    ppLine2: TppLine;
    ppLabel6: TppLabel;
    ppLabel8: TppLabel;
    ppLabel9: TppLabel;
    ppLabel10: TppLabel;
    ppLabel12: TppLabel;
    ppDBText1: TppDBText;
    ppDBText2: TppDBText;
    ppDBText3: TppDBText;
    ppDBText4: TppDBText;
    ppDBCalc1: TppDBCalc;
    ppDBText6: TppDBText;
    ppDBText7: TppDBText;
    ppDBText8: TppDBText;
    ppDBCalc2: TppDBCalc;
    ppPageSummaryBand1: TppPageSummaryBand;
    ppDBText5: TppDBText;
    ppLine3: TppLine;
    ppLabel11: TppLabel;
    ppDBText9: TppDBText;
    ppLabel7: TppLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxButtonCloseClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure OrderCDSBeforePost(DataSet: TDataSet);
    procedure cxButtonAddClick(Sender: TObject);
    procedure cxButtonExcelClick(Sender: TObject);
    procedure cxButtonDeleteClick(Sender: TObject);
    procedure cxButtonLogClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxGrid1Enter(Sender: TObject);
    procedure cxGrid1DBTableView1Column1GetDisplayText
      (Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure cxGrid1DBTableView1Column3PropertiesEditValueChanged
      (Sender: TObject);
    procedure OrderDetailCDSBeforePost(DataSet: TDataSet);
    procedure cxGrid1DBTableView1InitEdit(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit);
    procedure cxGrid1DBTableView1Column5PropertiesEditValueChanged
      (Sender: TObject);
    procedure cxCheckBox1Click(Sender: TObject);
  private
    FOrderID: Integer;
    number: Integer;
    procedure DoRefreshData;
    procedure DoSaveData;
    procedure DoDeleteData;
    procedure DoPrintData;
    procedure SetOrderID(const Value: Integer);
    function SumPrice(qty: Integer; price: Double): Double;
    function CheckDuplicateProducts: Boolean;
    { Private declarations }
  public
    class procedure DoShowForm(OrderListID: Integer);
    property OrderID: Integer read FOrderID write SetOrderID;
    { Public declarations }

  end;

var
  HOSxPPetshopOrderEntryForm: THOSxPPetshopOrderEntryForm;

implementation

uses BMSApplicationUtil, HOSxPDMU, siauto;
{$R *.dfm}

procedure THOSxPPetshopOrderEntryForm.cxButtonCloseClick(Sender: TObject);
begin
  Close;
end;

procedure THOSxPPetshopOrderEntryForm.cxButtonDeleteClick(Sender: TObject);
begin
  if MessageDlg('confirm Delete', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    DoDeleteData;
    Close;
  end;

end;

procedure THOSxPPetshopOrderEntryForm.cxButtonExcelClick(Sender: TObject);
begin
  if OrderCDS.RecordCount = 0 then
    Exit;
  DoExportCxGridToExcel(cxGrid1);

end;

procedure THOSxPPetshopOrderEntryForm.cxButtonLogClick(Sender: TObject);
begin
  simain.LogDebug('Button Log Click');
  SafeLoadPackage('HOSxPUserManagerPackage.bpl');
  ExecuteRTTIFunction
    ('HOSxPUserManagerLogViewerFormUnit.THOSxPUserManagerLogViewerForm',
    'DoShowForm', ['petshop_orders', IntToStr(FOrderID)]);
end;

procedure THOSxPPetshopOrderEntryForm.cxCheckBox1Click(Sender: TObject);
begin
  if cxCheckBox1.Checked then
  begin
    SetUserVariable('PETSHOP_ORDER_DETAIL_CHECK_PRINT', 'Y');
  end
  else
  begin
    SetUserVariable('PETSHOP_ORDER_DETAIL_CHECK_PRINT', 'N');
  end;
end;

procedure THOSxPPetshopOrderEntryForm.cxGrid1DBTableView1Column1GetDisplayText
  (Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  AText := IntToStr(ARecord.Index + 1)
end;

procedure THOSxPPetshopOrderEntryForm.
  cxGrid1DBTableView1Column3PropertiesEditValueChanged(Sender: TObject);

begin
  //
  if cxGrid1DBTableView1Column3.EditValue > 0 then
  begin
    cxGrid1DBTableView1Column4.EditValue :=
      GetSqlData('SELECT petshop_product_price FROM petshop_products WHERE ' +
      'petshop_product_id = ' + VarToStr(cxGrid1DBTableView1Column3.EditValue));
  end;

end;

procedure THOSxPPetshopOrderEntryForm.
  cxGrid1DBTableView1Column5PropertiesEditValueChanged(Sender: TObject);
var
  productID: Variant;
begin

  if cxGrid1DBTableView1Column5.EditValue > 0 then
  begin
    if cxGrid1DBTableView1Column4.EditValue <= 0 then
    begin
      ShowMessage('Please Select Product!');
      cxGrid1DBTableView1Column5.EditValue := 0;
      Exit;
    end
    else
    begin
      cxGrid1DBTableView1Column6.EditValue :=
        SumPrice(cxGrid1DBTableView1Column5.EditValue,
        cxGrid1DBTableView1Column4.EditValue);
    end;
  end;

end;

procedure THOSxPPetshopOrderEntryForm.cxGrid1DBTableView1InitEdit
  (Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit);
var
  lookup: TcxLookupComboBoxProperties;
begin
  if AItem = cxGrid1DBTableView1Column3 then
  begin
    if cxGrid1DBTableView1Column2.EditValue < 0 then
    begin
      ShowMessage('Please Select Product');
      Exit;
    end
    else
    begin
      lookup := TcxLookupComboBox(AEdit).Properties;
      ProductLookupCDS.Data :=
        HOSxP_GetDataSet('SELECT * FROM petshop_products ' +
        'WHERE petshop_product_type_id = ' +
        VarToStr(cxGrid1DBTableView1Column2.EditValue));
      lookup.ListSource := ProductLookupDS;
    end;

  end;

end;

procedure THOSxPPetshopOrderEntryForm.cxGrid1Enter(Sender: TObject);
begin
  if OrderDetailCDS.State in [dsBrowse] then
  begin
    OrderDetailCDS.Append;
  end;

end;

function THOSxPPetshopOrderEntryForm.CheckDuplicateProducts: Boolean;
var
  ProductList: TList;
  i, productID: Integer;
begin
  Result := True;
  ProductList := TList.Create;
  try
    OrderDetailCDS.First;
    while not OrderDetailCDS.Eof do
    begin
      productID := OrderDetailCDS.FieldByName('petshop_product_id').AsInteger;

      // ceck Product in ProductList
      for i := 0 to ProductList.Count - 1 do
        if Integer(ProductList[i]) = productID then
        begin
          ShowMessage('Duplicate product found! Please remove the duplicate '
            + 'item.');
          Result := False;
          Exit;
        end;

      // Add productID in ProductList
      ProductList.Add(Pointer(productID));

      OrderDetailCDS.Next;
    end;
  finally
    ProductList.Free;
  end;
end;

procedure THOSxPPetshopOrderEntryForm.cxButtonAddClick(Sender: TObject);
begin
  if cxDBLookupComboBox1.Text = '' then
  begin
    ShowMessage('Please Select Customer Name');
    Exit;
  end;

  if cxDBLookupComboBox2.Text = '' then
  begin
    ShowMessage('Please Select Employee Name');
    Exit;
  end;

  if not CheckDuplicateProducts then
    Exit;

  OrderDetailCDS.First;
  while not OrderDetailCDS.Eof do
  begin
    if OrderDetailCDS.FieldByName('petshop_order_detail_qty').AsInteger < 1 then
    begin
      ShowMessage('Quantity must be greater than 0. Please correct it.');
      Exit;
    end;
    OrderDetailCDS.Next;
  end;

  DoSaveData;
  if cxCheckBox1.Checked then
    DoPrintData;
  Close;
end;

procedure THOSxPPetshopOrderEntryForm.DoDeleteData;
begin
  simain.LogDebug('DoDeleteData');
  if OrderCDS.State in [dsEdit] then
  begin
    OrderCDS.Cancel;
  end;

  while not OrderDetailCDS.Eof do
  begin
    OrderDetailCDS.Delete;
  end;

  if OrderDetailCDS.ChangeCount > 0 then
  begin
    HOSxP_UpdateDelta_log(OrderDetailCDS,
      'SELECT * FROM petshop_order_details WHERE petshop_order_id = ' +
      IntToStr(FOrderID), 'petshop_order_details', IntToStr(FOrderID), '');
    OrderCDS.MergeChangeLog;
  end;

  if OrderCDS.RecordCount > 0 then
  begin
    OrderCDS.Delete;
  end;
  if OrderCDS.ChangeCount > 0 then
  begin
    HOSxP_UpdateDelta_log(OrderCDS,
      'SELECT * FROM petshop_orders WHERE petshop_order_id = ' +
      IntToStr(FOrderID), 'petshop_orders', IntToStr(FOrderID), '');
    OrderCDS.MergeChangeLog;
  end;
end;

procedure THOSxPPetshopOrderEntryForm.DoPrintData;
begin
  PrintCDS.Data := HOSxP_GetDataSet(' SELECT * FROM petshop_order_details pod' +
    ' LEFT JOIN petshop_products pp ON pp.petshop_product_id = pod.petshop_product_id'
    + ' LEFT JOIN petshop_product_types ppt ON ppt.petshop_product_type_id = pp.petshop_product_type_id'
    + ' LEFT JOIN petshop_orders po ON po.petshop_order_id = pod.petshop_order_id'
    + ' LEFT JOIN petshop_customers pc ON pc.petshop_customer_id = po.petshop_customer_id'
    + ' LEFT JOIN petshop_employees pe ON pe.petshop_employee_id = po.petshop_employee_id'
    + ' WHERE pod.petshop_order_id = ' + IntToStr(FOrderID));
  ppReport1.Print;
end;

procedure THOSxPPetshopOrderEntryForm.DoRefreshData;
begin
  simain.LogDebug('Do Refresh Data');
  // Order
  OrderCDS.Data := HOSxP_GetDataSet
    ('SELECT * FROM petshop_orders WHERE petshop_order_id = ' +
    IntToStr(FOrderID));

  // Order Detail
  OrderDetailCDS.Data := HOSxP_GetDataSet
    ('SELECT * FROM petshop_order_details pod ' +
    'LEFT JOIN petshop_products pp on pod.petshop_product_id = pp.petshop_product_id '
    + 'WHERE pod.petshop_order_id =' + IntToStr(FOrderID));

  if OrderCDS.RecordCount = 0 then
  begin
    OrderCDS.Append;
    OrderCDS.FieldByName('petshop_order_date').AsDateTime := GetServerDateTime;
    OrderCDS.FieldByName('petshop_order_number').AsString :=
      Format('%.6d', [number]);
  end
  else
  begin
    OrderCDS.Edit;
  end;

end;

procedure THOSxPPetshopOrderEntryForm.DoSaveData;
begin
  if OrderCDS.State in [dsInsert, dsEdit] then
  begin
    OrderCDS.Post;
  end;

  if OrderCDS.ChangeCount > 0 then
  begin
    HOSxP_UpdateDelta_log(OrderCDS,
      'SELECT * FROM petshop_orders WHERE petshop_order_id = ' +
      IntToStr(FOrderID), 'petshop_orders', IntToStr(FOrderID), '');

    OrderCDS.MergeChangeLog;
  end;

  if OrderDetailCDS.State in [dsInsert, dsEdit] then
  begin
    OrderDetailCDS.Post;
  end;

  if OrderDetailCDS.ChangeCount > 0 then
  begin
    HOSxP_UpdateDelta_log(OrderDetailCDS,
      'SELECt * FROM petshop_order_details WHERE petshop_order_id = ' +
      IntToStr(FOrderID), 'petshop_order_details', IntToStr(FOrderID), '');

    OrderDetailCDS.MergeChangeLog;
  end;

end;

class procedure THOSxPPetshopOrderEntryForm.DoShowForm(OrderListID: Integer);
begin
  HOSxPPetshopOrderEntryForm := THOSxPPetshopOrderEntryForm.Create(Application);
  try
    HOSxPPetshopOrderEntryForm.OrderID := OrderListID;
    HOSxPPetshopOrderEntryForm.ShowModal;
  finally
    HOSxPPetshopOrderEntryForm.Free;
  end;
end;

procedure THOSxPPetshopOrderEntryForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure THOSxPPetshopOrderEntryForm.FormCreate(Sender: TObject);
begin
  simain.LogDebug('FormCreate');
  CustomerCDS.Data := HOSxP_GetDataSet
    ('SELECT petshop_customer_id, petshop_customer_name FROM  ' +
    'petshop_customers');

  EmployeeCDS.Data := HOSxP_GetDataSet
    ('SELECT petshop_employee_id, petshop_employee_name FROM ' +
    'petshop_employees');

  ProductTypeCDS.Data := HOSxP_GetDataSet
    ('SELECT petshop_product_type_id, petshop_product_type_name FROM petshop_product_types');

  ProductCDS.Data := HOSxP_GetDataSet
    ('SELECT petshop_product_id, petshop_product_name FROM petshop_products');

  OrderCDS.Data := HOSxP_GetDataSet('SELECT * FROM petshop_orders');

  // Set Order Number
  if OrderCDS.FieldByName('petshop_order_number').IsNull then
  begin
    number := 1;
  end
  else
  begin
    number := GetSQLIntegerData('SELECT MAX(CAST(petshop_order_number AS INT))+'
      + '1 FROM petshop_orders');
  end;

  // checke box Print Default
  if GetUserVariable('PETSHOP_ORDER_DETAIL_CHECK_PRINT') = 'Y' then
  begin
    cxCheckBox1.Checked := True;
  end;
end;

procedure THOSxPPetshopOrderEntryForm.FormShow(Sender: TObject);
begin
  simain.LogDebug('FormShow');
  if OrderCDS.State in [dsInsert] then
  begin
    cxButtonDelete.Enabled := False;
  end;

end;

procedure THOSxPPetshopOrderEntryForm.OrderCDSBeforePost(DataSet: TDataSet);
begin
  if OrderCDS.State in [dsInsert] then
  begin
    OrderCDS.FieldByName('petshop_order_id').AsInteger := FOrderID;
    OrderCDS.FieldByName('petshop_order_createdat').AsDateTime :=
      GetServerDateTime;
  end;

  OrderCDS.FieldByName('petshop_order_updatedat').AsDateTime :=
    GetServerDateTime;

end;

procedure THOSxPPetshopOrderEntryForm.OrderDetailCDSBeforePost
  (DataSet: TDataSet);
begin
  if OrderDetailCDS.State in [dsInsert] then
  begin
    repeat
      OrderDetailCDS.FieldByName('petshop_order_detail_id').AsInteger :=
        GetSerialNumber('petshop_order_detail_id');
    until GetSqlData
      ('SELECT COUNT(*) FROM petshop_order_details WHERE petshop_order_detail_id = '
      + OrderDetailCDS.FieldByName('petshop_order_detail_id').AsString) = 0;

    OrderDetailCDS.FieldByName('petshop_order_id').AsInteger := FOrderID;
    OrderDetailCDS.FieldByName('petshop_order_detail_createdat').AsDateTime :=
      GetServerDateTime;
  end;

  OrderDetailCDS.FieldByName('petshop_order_detail_updatedat').AsDateTime :=
    GetServerDateTime;

end;

procedure THOSxPPetshopOrderEntryForm.SetOrderID(const Value: Integer);
begin
  FOrderID := Value;

  if FOrderID = 0 then
  begin
    repeat
      FOrderID := GetSerialNumber('petshop_order_id');
    until GetSqlData
      ('SELECT COUNT(*) FROM petshop_orders WHERE petshop_order_id = ' +
      IntToStr(FOrderID)) = 0;
  end;
  DoRefreshData;
end;

function THOSxPPetshopOrderEntryForm.SumPrice(qty: Integer;
  price: Double): Double;
begin
  Result := price * qty;
end;

end.
