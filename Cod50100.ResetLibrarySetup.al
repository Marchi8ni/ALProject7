page 50149 "Library Setup Debug"
{
    Caption = 'Library Setup Debug';
    PageType = List;
    SourceTable = "Library Setup";
    ApplicationArea = All;
    UsageCategory = Administration;

    InsertAllowed = true;
    ModifyAllowed = true;
    DeleteAllowed = true;   // ← KLÍČOVÉ

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field("Book No. Series"; Rec."Book No. Series")
                {
                    ApplicationArea = All;
                }
                field("Loan No. Series"; Rec."Loan No. Series")
                {
                    ApplicationArea = All;
                }
                field("Reader No. Series"; Rec."Reader No. Series")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
