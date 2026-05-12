table 50106 "Moje tabulka"
{
    fields
    {
        field(1; Code; Code[10])
        {
            Caption = 'Code';
        }
        field(2; Description; Text[50])
        {
            Caption = 'Popis';
        }
        field(3; "Item no."; Code[20])
        {
            Caption = 'Item no.';

            trigger OnValidate()
            begin
                if (xRec."Item no." <> '') and (Rec."Item no." = '') then
                    Error('Pole nemuže zustat prázdné!');
            end;

            trigger OnLookup()
            var
                item: Record Item;
            begin
                if page.RunModal(0, item) = Action::LookupOK then
                    Rec."Item no." := Item."no.";
            end;
        }
        field(4; "Created at"; DateTime)
        {
            Caption = 'Created at';
        }
        field(5; "Changed At"; DateTime)
        {
            Caption = 'Changed at';
        }
    }

    keys
    {
        key(PK; Code)
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    begin
        "Created at" := CurrentDateTime
    end;

    trigger OnModify()
    begin
        "Changed At" := CurrentDateTime
    end;

    trigger OnRename()
    begin
        Message('Záznam byl změněn. Původní klíč %1, nový klíč %2', xRec.Code, Rec.Code);
    end;

    trigger OnDelete()
    begin
        Message('Záznam %1 byl smazán', Rec.Code);
    end;
}