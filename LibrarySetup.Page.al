page 50100 "Library Setup"
{
    Caption = 'Library Setup';
    PageType = Card;
    ApplicationArea = all;
    UsageCategory = Administration;
    SourceTable = "Library Setup";
    InsertAllowed = false;    // uživatel nemůže přidat nový řádek
    DeleteAllowed = false;    // uživatel nemůže smazat záznam

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Book No. Series"; Rec."Book No. Series")
                {
                    ToolTip = 'Specifies the value of the Book No. Series field.', Comment = '%';
                }
                field("Loan No. Series"; Rec."Loan No. Series")
                {
                    ToolTip = 'Specifies the value of the Loan No. Series field.', Comment = '%';
                }
                field("Reader No. Series"; Rec."Reader No. Series")
                {
                    ToolTip = 'Specifies the value of the Reader No. Series field.', Comment = '%';
                }
            }
        }
    }
    trigger OnOpenPage()
    begin
        if not Rec.Get('LIB') then begin
            Rec.Init();
            Rec."Code" := 'LIB';
            Rec.Insert();
        end;
        // pokud záznam existuje, jen ho načteme - nic neděláme
    end;
}