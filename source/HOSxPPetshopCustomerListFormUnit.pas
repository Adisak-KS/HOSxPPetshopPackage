unit HOSxPPetshopCustomerListFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Menus, StdCtrls, cxButtons,
  cxLabel, cxTextEdit,
  cxGroupBox, JvExControls, JvNavigationPane, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, DB,
  cxDBData, DBClient, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid;

type
  THOSxPPetshopCustomerListForm = class(TForm)
    PanelTop: TPanel;
    PanelBottom: TPanel;
    PanelCenter: TPanel;
    JvNavPanelHeader1: TJvNavPanelHeader;
    cxGroupBox1: TcxGroupBox;
    cxTextEdit1: TcxTextEdit;
    cxLabel1: TcxLabel;
    cxButtonSearch: TcxButton;
    cxGroupBox2: TcxGroupBox;
    cxButtonLog: TcxButton;
    cxButtonExcel: TcxButton;
    cxButtonAdd: TcxButton;
    cxButtonClose: TcxButton;
    cxButtonEdit: TcxButton;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    cxGrid1DBTableView1Column6: TcxGridDBColumn;
    CustomerCDS: TClientDataSet;
    CustomerDS: TDataSource;
    procedure cxGrid1DBTableView1Column1GetDisplayText
      (Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxButtonCloseClick(Sender: TObject);
    procedure cxButtonSearchClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cxButtonAddClick(Sender: TObject);
    procedure cxButtonEditClick(Sender: TObject);
    procedure cxButtonExcelClick(Sender: TObject);
    procedure cxButtonLogClick(Sender: TObject);
  private
    { Private declarations }
    procedure DoRefreshData;
  public
    { Public declarations }
  end;

var
  HOSxPPetshopCustomerListForm: THOSxPPetshopCustomerListForm;

implementation

uses BMSApplicationUtil, HOSxPDMU, siauto;
{$R *.dfm}

procedure THOSxPPetshopCustomerListForm.cxButtonAddClick(Sender: TObject);
begin
  ExecuteRTTIFunction
    ('HOSxPPetshopCustomerEntryFormUnit.THOSxPPetshopCustomerEntryForm',
    'DoShowForm', [0]);
  DoRefreshData;
end;

procedure THOSxPPetshopCustomerListForm.cxButtonCloseClick(Sender: TObject);
begin
  Close;
end;

procedure THOSxPPetshopCustomerListForm.cxButtonEditClick(Sender: TObject);
begin
  simain.LogDebug('Button Edit Click');
  if CustomerCDS.RecordCount = 0 then
    Exit;
  ExecuteRTTIFunction
    ('HOSxPPetshopCustomerEntryFormUnit.THOSxPPetshopCustomerEntryForm',
    'DoShowForm', [CustomerCDS.FieldByName('petshop_customer_id').asInteger]);
  DoRefreshData;

  simain.LogDebug('ID Customer Edit : ' +
    IntToStr(CustomerCDS.FieldByName('petshop_customer_id').asInteger));
end;

procedure THOSxPPetshopCustomerListForm.cxButtonExcelClick(Sender: TObject);
begin
  simain.LogDebug('Button Excel Click');
  if CustomerCDS.RecordCount = 0 then
    Exit;
  DoExportCxGridToExcel(cxGrid1);
end;

procedure THOSxPPetshopCustomerListForm.cxButtonLogClick(Sender: TObject);
begin
  simain.LogDebug('Button Log Click');

  SafeLoadPackage('HOSxPUserManagerPackage.bpl');
  ExecuteRTTIFunction
    ('HOSxPUserManagerLogViewerFormUnit.THOSxPUserManagerLogViewerForm',
    'DoShowForm', ['petshop_customers', '']);
end;

procedure THOSxPPetshopCustomerListForm.cxButtonSearchClick(Sender: TObject);
begin
  DoRefreshData;
end;

procedure THOSxPPetshopCustomerListForm.cxGrid1DBTableView1Column1GetDisplayText
  (Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  AText := IntToStr(ARecord.index + 1);
end;

procedure THOSxPPetshopCustomerListForm.DoRefreshData;
var
  search: String;
begin
  search := '';

  if Trim(cxTextEdit1.Text) <> '' then
  begin
    search := ' AND petshop_customer_name LIKE ' +
      QuotedStr('%' + Trim(cxTextEdit1.Text) + '%');
  end;

  CustomerCDS.Data := HOSxP_GetDataSet
    ('SELECT * FROM petshop_customers WHERE 1=1 ' + search);

end;

procedure THOSxPPetshopCustomerListForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure THOSxPPetshopCustomerListForm.FormCreate(Sender: TObject);
begin
  DoRefreshData;
end;

end.
