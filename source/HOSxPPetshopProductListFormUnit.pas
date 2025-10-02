unit HOSxPPetshopProductListFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus, StdCtrls,
  cxButtons, JvExControls, JvNavigationPane, ExtCtrls, cxControls, cxContainer,
  cxEdit, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, DB, cxDBData, DBClient,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, cxTextEdit, cxLabel, cxGroupBox,
  cxCurrencyEdit;

type
  THOsxPPetshopProductListForm = class(TForm)
    PanelTop: TPanel;
    PanelBottom: TPanel;
    PanelCenter: TPanel;
    JvNavPanelHeader1: TJvNavPanelHeader;
    cxButtonLog: TcxButton;
    cxButtonExcel: TcxButton;
    cxButtonAdd: TcxButton;
    cxButtonEdit: TcxButton;
    cxButtonClose: TcxButton;
    cxGroupBox1: TcxGroupBox;
    cxGroupBox2: TcxGroupBox;
    cxLabel1: TcxLabel;
    cxTextEdit1: TcxTextEdit;
    cxButtonSearch: TcxButton;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    cxGrid1DBTableView1Column6: TcxGridDBColumn;
    ProductCDS: TClientDataSet;
    ProductDS: TDataSource;
    cxGrid1DBTableView1Column7: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxButtonCloseClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cxButtonSearchClick(Sender: TObject);
    procedure cxButtonExcelClick(Sender: TObject);
    procedure cxButtonLogClick(Sender: TObject);
    procedure cxGrid1DBTableView1Column1GetDisplayText
      (Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure cxButtonAddClick(Sender: TObject);
    procedure cxButtonEditClick(Sender: TObject);
  private
    procedure DoRefreshData;
    { Private declarations }

  public
    { Public declarations }
  end;

var
  HOsxPPetshopProductListForm: THOsxPPetshopProductListForm;

implementation

uses BMSApplicationUtil, HOSxPDMU, siAuto;

{$R *.dfm}

procedure THOsxPPetshopProductListForm.cxButtonAddClick(Sender: TObject);
begin
  simain.LogDebug('ButtonAddClick');
  ExecuteRTTIFunction
    ('HOSxPPetshopProductEntryFormUnit.THOSxPPetshopProductEntryForm',
    'DoShowForm', [0]);
  DoRefreshData;
end;

procedure THOsxPPetshopProductListForm.cxButtonCloseClick(Sender: TObject);
begin
  Close;
end;

procedure THOsxPPetshopProductListForm.cxButtonEditClick(Sender: TObject);
begin
  simain.LogDebug('Button Edit Click');
  if ProductCDS.RecordCount = 0 then
    Exit;
  ExecuteRTTIFunction
    ('HOSxPPetshopProductEntryFormUnit.THOSxPPetshopProductEntryForm',
    'DoShowForm', [ProductCDS.FieldByName('petshop_product_id').asInteger]);
  DoRefreshData;
end;

procedure THOsxPPetshopProductListForm.cxButtonExcelClick(Sender: TObject);
begin
  simain.LogDebug('Button Excel Click');
  if ProductCDS.RecordCount = 0 then
    Exit;

  DoExportCxGridToExcel(cxGrid1);

end;

procedure THOsxPPetshopProductListForm.cxButtonLogClick(Sender: TObject);
begin
  simain.LogDebug('Button Log Click');

  SafeLoadPackage('HOSxPUserManagerPackage.bpl');
  ExecuteRTTIFunction
    ('HOSxPUserManagerLogViewerFormUnit.THOSxPUserManagerLogViewerForm',
    'DoShowForm', ['petshop_products', '']);
end;

procedure THOsxPPetshopProductListForm.cxButtonSearchClick(Sender: TObject);
begin
  DoRefreshData
end;

procedure THOsxPPetshopProductListForm.cxGrid1DBTableView1Column1GetDisplayText
  (Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  AText := IntToStr(ARecord.Index + 1);
end;

procedure THOsxPPetshopProductListForm.DoRefreshData;
var
  search: String;
begin
  search := '';

  if Trim(cxTextEdit1.Text) <> '' then
  begin
    search := 'AND pp.petshop_product_name LIKE ' +
      QuotedStr('%' + Trim(cxTextEdit1.Text) + '%') +
      ' OR ppt.petshop_product_type_name LIKE ' +
      QuotedStr('%' + Trim(cxTextEdit1.Text) + '%');
  end;

  ProductCDS.Data := HOSxP_GetDataSet('SELECT * FROM petshop_products pp LEFT '
    + 'JOIN petshop_product_types ppt ON ppt.petshop_product_type_id = ' +
    'pp.petshop_product_type_id WHERE 1 = 1 ' + search);
end;

procedure THOsxPPetshopProductListForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure THOsxPPetshopProductListForm.FormCreate(Sender: TObject);
begin
  DoRefreshData;
end;

end.
