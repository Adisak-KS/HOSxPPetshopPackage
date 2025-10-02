unit HOSxPPetshopProductTypeListFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, JvExControls, JvNavigationPane, ExtCtrls, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Menus, cxControls, cxContainer, cxEdit, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, DB, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxTextEdit, cxLabel, cxGroupBox, StdCtrls, cxButtons, DBClient;

type
  THOSxPPetshopProductTypeListForm = class(TForm)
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
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    ProductTypeDS: TDataSource;
    ProductTypeCDS: TClientDataSet;
    procedure cxGrid1DBTableView1Column1GetDisplayText
      (Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxButtonCloseClick(Sender: TObject);
    procedure cxButtonSearchClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cxButtonExcelClick(Sender: TObject);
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
  HOSxPPetshopProductTypeListForm: THOSxPPetshopProductTypeListForm;

implementation

uses BMSApplicationUtil, HOSxPDMU, SiAuto;

{$R *.dfm}

procedure THOSxPPetshopProductTypeListForm.cxButtonLogClick(Sender: TObject);
begin
  simain.LogDebug('Button Log Click');

  SafeLoadPackage('HOSxPUserManagerPackage.bpl');
  ExecuteRTTIFunction
    ('HOSxPUserManagerLogViewerFormUnit.THOSxPUserManagerLogViewerForm',
    'DoShowForm', ['petshop_product_types', '']);
end;

procedure THOSxPPetshopProductTypeListForm.cxButtonExcelClick(Sender: TObject);
begin
  simain.LogDebug('Button Excel Click');
  if ProductTypeCDS.RecordCount = 0 then
    Exit;
  DoExportCxGridToExcel(cxGrid1);
end;

procedure THOSxPPetshopProductTypeListForm.cxButtonAddClick(Sender: TObject);
begin
  simain.LogDebug('Button Add Click');
  ExecuteRTTIFunction
    ('HOSxPPetshopProductTypeEntryFormUnit.THOSxPPetshopProductTypeEntryForm',
    'DoShowForm', [0]);
  DoRefreshData;
end;

procedure THOSxPPetshopProductTypeListForm.cxButtonEditClick(Sender: TObject);
begin
  simain.LogDebug('Button Edit Click');
  if ProductTypeCDS.RecordCount = 0 then
    Exit;
  ExecuteRTTIFunction
    ('HOSxPPetshopProductTypeEntryFormUnit.THOSxPPetshopProductTypeEntryForm',
    'DoShowForm', [ProductTypeCDS.FieldByName('petshop_product_type_id')
    .asInteger]);
  DoRefreshData;
end;

procedure THOSxPPetshopProductTypeListForm.cxButtonCloseClick(Sender: TObject);
begin
  Close;
end;

procedure THOSxPPetshopProductTypeListForm.cxButtonSearchClick(Sender: TObject);
begin
  DoRefreshData;
end;

procedure THOSxPPetshopProductTypeListForm.
  cxGrid1DBTableView1Column1GetDisplayText(Sender: TcxCustomGridTableItem;
  ARecord: TcxCustomGridRecord; var AText: string);
begin
  AText := IntToStr(ARecord.Index + 1);
end;

procedure THOSxPPetshopProductTypeListForm.DoRefreshData;
var
  search: String;
begin
  search := '';

  if Trim(cxTextEdit1.Text) <> '' then
  begin
    search := 'AND petshop_product_type_name LIKE ' +
      QuotedStr('%' + Trim(cxTextEdit1.Text) + '%');
  end;

  ProductTypeCDS.Data := HOSxP_GetDataSet
    ('SELECT * FROM petshop_product_types WHERE 1 = 1 ' + search);
end;

procedure THOSxPPetshopProductTypeListForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure THOSxPPetshopProductTypeListForm.FormCreate(Sender: TObject);
begin
  DoRefreshData;
end;

end.
