unit HOSxPPetshopEmployeeListFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus, cxControls,
  cxContainer, cxEdit, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, DB, cxDBData, cxTextEdit,
  JvExControls, JvNavigationPane, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  cxLabel, cxGroupBox, StdCtrls, cxButtons, ExtCtrls, DBClient;

type
  THOSxPPetshopEmployeeListForm = class(TForm)
    EmployeeCDS: TClientDataSet;
    PanelBottom: TPanel;
    cxButtonAdd: TcxButton;
    cxButtonClose: TcxButton;
    cxButtonEdit: TcxButton;
    PanelCenter: TPanel;
    cxGroupBox1: TcxGroupBox;
    cxButtonSearch: TcxButton;
    cxLabel1: TcxLabel;
    cxTextEdit1: TcxTextEdit;
    cxGroupBox2: TcxGroupBox;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    cxGrid1DBTableView1Column6: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    PanelTop: TPanel;
    JvNavPanelHeader1: TJvNavPanelHeader;
    cxButtonLog: TcxButton;
    cxButtonExcel: TcxButton;
    EmployeeDS: TDataSource;
    procedure cxGrid1DBTableView1Column1GetDisplayText
      (Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxButtonCloseClick(Sender: TObject);
    procedure cxButtonSearchClick(Sender: TObject);
    procedure cxButtonAddClick(Sender: TObject);
    procedure cxButtonEditClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cxButtonLogClick(Sender: TObject);
    procedure cxButtonExcelClick(Sender: TObject);
  private
    procedure DoRefreshData;
    { Private declarations }

  public
    { Public declarations }
  end;

var
  HOSxPPetshopEmployeeListForm: THOSxPPetshopEmployeeListForm;

implementation

uses BMSApplicationUtil, HOSxPDMU, siauto;

{$R *.dfm}

procedure THOSxPPetshopEmployeeListForm.cxButtonAddClick(Sender: TObject);
begin
  simain.LogDebug('Button Add Click');
  ExecuteRTTIFunction
    ('HOSxPPetshopEmployeeEntryFormUnit.THOSxPPetshopEmployeeEntryForm',
    'DoShowForm', [0]);
  DoRefreshData;
end;

procedure THOSxPPetshopEmployeeListForm.cxButtonCloseClick(Sender: TObject);
begin
  Close;
end;

procedure THOSxPPetshopEmployeeListForm.cxButtonEditClick(Sender: TObject);
begin
  simain.LogDebug('Button Edit Click');
  if EmployeeCDS.RecordCount = 0 then
    Exit;
  ExecuteRTTIFunction
    ('HOSxPPetshopEmployeeEntryFormUnit.THOSxPPetshopEmployeeEntryForm',
    'DoShowForm', [EmployeeCDS.FieldByName('petshop_employee_id').asInteger]);
  DoRefreshData;

end;

procedure THOSxPPetshopEmployeeListForm.cxButtonExcelClick(Sender: TObject);
begin
  simain.LogDebug('Button Excel Click');
  if EmployeeCDS.RecordCount = 0 then
    Exit;
  DoExportCxGridToExcel(cxGrid1);
end;

procedure THOSxPPetshopEmployeeListForm.cxButtonLogClick(Sender: TObject);
begin
  simain.LogDebug('Button Log Click');

  SafeLoadPackage('HOSxPUserManagerPackage.bpl');
  ExecuteRTTIFunction
    ('HOSxPUserManagerLogViewerFormUnit.THOSxPUserManagerLogViewerForm',
    'DoShowForm', ['petshop_employees', '']);
end;

procedure THOSxPPetshopEmployeeListForm.cxButtonSearchClick(Sender: TObject);
begin
  DoRefreshData;
end;

procedure THOSxPPetshopEmployeeListForm.cxGrid1DBTableView1Column1GetDisplayText
  (Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  AText := IntToStr(ARecord.Index + 1);
end;

procedure THOSxPPetshopEmployeeListForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure THOSxPPetshopEmployeeListForm.FormCreate(Sender: TObject);
begin
  DoRefreshData;
end;

procedure THOSxPPetshopEmployeeListForm.DoRefreshData;
var
  search: string;
begin
  simain.LogDebug('DoRefreshData');
  search := '';

  if Trim(cxTextEdit1.Text) <> '' then
  begin
    search := 'AND petshop_employee_name LIKE ' +
      QuotedStr('%' + Trim(cxTextEdit1.Text) + '%')
  end;

  EmployeeCDS.Data := HOSxP_GetDataSet
    ('SELECT * FROM petshop_employees WHERE 1=1 ' + search);
end;

end.
