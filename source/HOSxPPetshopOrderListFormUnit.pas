unit HOSxPPetshopOrderListFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus,
  StdCtrls, cxButtons, JvExControls, JvNavigationPane, cxControls, cxContainer,
  cxEdit, ComCtrls, dxCore, cxDateUtils, cxMaskEdit, cxDropDownEdit, cxCalendar,
  cxTextEdit, cxLabel, cxGroupBox, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, DB,
  cxDBData, DBClient, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, cxSpinEdit;

type
  THOSxPPetshopOrderListForm = class(TForm)
    PanelTop: TPanel;
    PanelBottom: TPanel;
    PanelCenter: TPanel;
    JvNavPanelHeader1: TJvNavPanelHeader;
    cxButtonAdd: TcxButton;
    cxButtonLog: TcxButton;
    cxButtonEdit: TcxButton;
    cxButtonClose: TcxButton;
    cxButtonExcel: TcxButton;
    cxGroupBox1: TcxGroupBox;
    cxGroupBox2: TcxGroupBox;
    cxLabel1: TcxLabel;
    cxTextEditName: TcxTextEdit;
    cxLabel2: TcxLabel;
    cxDateEditStart: TcxDateEdit;
    cxLabel3: TcxLabel;
    cxDateEditEnd: TcxDateEdit;
    cxButtonSearch: TcxButton;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxLabel4: TcxLabel;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    cxGrid1DBTableView1Column6: TcxGridDBColumn;
    OrderCDS: TClientDataSet;
    OrderDS: TDataSource;
    cxGrid1DBTableView1Column7: TcxGridDBColumn;
    cxSpinEditNumber: TcxSpinEdit;
    procedure cxGrid1DBTableView1Column1GetDisplayText
      (Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure cxButtonExcelClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxButtonCloseClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cxButtonSearchClick(Sender: TObject);
    procedure cxButtonLogClick(Sender: TObject);
    procedure cxButtonAddClick(Sender: TObject);
    procedure cxButtonEditClick(Sender: TObject);
  private
    procedure DoRefreshData;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  HOSxPPetshopOrderListForm: THOSxPPetshopOrderListForm;

implementation

uses BMSApplicationUtil, HOSxPDMU, SiAuto;

{$R *.dfm}

procedure THOSxPPetshopOrderListForm.cxButtonAddClick(Sender: TObject);
begin
  ExecuteRTTIFunction
    ('HOSxPPetshopOrderEntryFormUnit.THOSxPPetshopOrderEntryForm',
    'DoShowForm', [0]);
  DoRefreshData;
end;

procedure THOSxPPetshopOrderListForm.cxButtonCloseClick(Sender: TObject);
begin
  Close;
end;

procedure THOSxPPetshopOrderListForm.cxButtonEditClick(Sender: TObject);
begin
  if OrderCDS.RecordCount = 0 then
    Exit;
  ExecuteRTTIFunction
    ('HOSxPPetshopOrderEntryFormUnit.THOSxPPetshopOrderEntryForm', 'DoShowForm',
    [OrderCDS.FieldByName('petshop_order_id').AsInteger]);
  DoRefreshData;
end;

procedure THOSxPPetshopOrderListForm.cxButtonExcelClick(Sender: TObject);
begin
  if OrderCDS.RecordCount = 0 then
    Exit;
  DoExportCxGridToExcel(cxGrid1);

end;

procedure THOSxPPetshopOrderListForm.cxButtonLogClick(Sender: TObject);
begin
  SafeLoadPackage('HOSxPUserManagerPackage.bpl');
  ExecuteRTTIFunction
    ('HOSxPUserManagerLogViewerFormUnit.THOSxPUserManagerLogViewerForm',
    'DoShowForm', ['petshop_orders', '']);
end;

procedure THOSxPPetshopOrderListForm.cxButtonSearchClick(Sender: TObject);
begin
  DoRefreshData;
end;

procedure THOSxPPetshopOrderListForm.cxGrid1DBTableView1Column1GetDisplayText
  (Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  AText := IntToStr(ARecord.Index + 1);
end;

procedure THOSxPPetshopOrderListForm.DoRefreshData;
var
  name, orderNumber, date: String;
begin

  name := '';
  orderNumber := '';
  date := '';

  // Filter Name
  if Trim(cxTextEditName.Text) <> '' then
  begin
    name := ' AND (pc.petshop_customer_name LIKE ' +
      QuotedStr('%' + Trim(cxTextEditName.Text) + '%') +
      ' OR pe.petshop_employee_name LIKE ' +
      QuotedStr('%' + Trim(cxTextEditName.Text) + '%') + ')';
  end;

  // Filter Order Number
  if cxSpinEditNumber.Value > 0 then
  begin
    orderNumber := ' AND po.petshop_order_number LIKE ' +
      QuotedStr('%' + FormatFloat('000000', cxSpinEditNumber.Value) + '%');
  end;

  // Filter  Date
  if (cxDateEditStart.Text <> '') and (cxDateEditEnd.Text <> '') then
  begin
    date := ' AND DATE(po.petshop_order_date) BETWEEN ' +
      QuotedStr(FormatDateTime('yyyy-mm-dd', cxDateEditStart.date)) + ' AND ' +
      QuotedStr(FormatDateTime('yyyy-mm-dd', cxDateEditEnd.date));
  end;

  OrderCDS.Data := HOSxP_GetDataSet('SELECT po.*, ' +
    ' pc.petshop_customer_id, pc.petshop_customer_name, ' +
    ' pe.petshop_employee_id, pe.petshop_employee_name ' +
    ' FROM petshop_orders po ' +
    ' LEFT JOIN petshop_customers pc ON pc.petshop_customer_id = po.petshop_customer_id '
    + ' LEFT JOIN petshop_employees pe ON pe.petshop_employee_id = po.petshop_employee_id '
    + ' WHERE 1 = 1 ' + name + orderNumber + date);
end;

procedure THOSxPPetshopOrderListForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure THOSxPPetshopOrderListForm.FormCreate(Sender: TObject);
begin
  DoRefreshData;
end;

end.
