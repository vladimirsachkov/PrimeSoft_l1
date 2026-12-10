unit Unit2;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Imaging.jpeg,
  Vcl.ExtCtrls;

type
  TForm2 = class(TForm)
    Image2: TImage;
    Label1: TLabel;
    cbVariant: TComboBox;
    Button1: TButton;
    eStoimost: TEdit;
    eNalog: TEdit;
    Label2: TLabel;
    Label3: TLabel;
    eSum: TEdit;
    Label4: TLabel;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form2: TForm2;

implementation

{$R *.dfm}

procedure TForm2.Button1Click(Sender: TObject);
var summa: double;
begin
  summa := StrToFloat(eStoimost.Text);

  if cbVariant.ItemIndex = 0 then
    summa := summa + StrToFloat(eNalog.Text)
  else
    summa := summa * 1.18;

  eSum.Text := FloatToStr(summa);
end;

end.
