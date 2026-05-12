table 50101 Reader
{
    Caption = 'Reader';
    DataClassification = ToBeClassified;
    LookupPageId = ReaderList;
    DrillDownPageId = ReaderCard;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(2; "Full Name"; Text[100])
        {
            Caption = 'Full Name';
        }
        field(4; Address; Text[100])
        {
            Caption = 'Address';
        }
        field(5; Address2; Text[100])
        {
            Caption = 'Address2';
        }
        field(6; City; Text[30])
        {
            Caption = 'City';
        }
        field(7; "Post Code"; Text[10])
        {
            Caption = 'Post Code';
        }
        field(8; "Phone No."; Text[30])
        {
            Caption = 'Phone No.';
        }
        field(9; "Mobile Phone No."; Text[30])
        {
            Caption = 'Mobile Phone No.';
        }
        field(10; "E-Mail"; Text[80])
        {
            Caption = 'E-Mail';

            trigger OnValidate()
            var
                MailManagement: Codeunit "Mail Management";
            begin
                if "E-Mail" <> '' then
                    MailManagement.CheckValidEmailAddresses("E-Mail");
            end;
        }
        field(11; "Company Name"; text[100])
        {
            Caption = 'Company Name';
        }

    }
    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    var
        LibrarySetup: Record "Library Setup";
        NoSeries: Codeunit "No. Series";
    begin
        if "No." = '' then begin
            LibrarySetup.Get('LIB');
            "No." := NoSeries.GetNextNo(LibrarySetup."Reader No. Series", Today, true);
        end;
    end;
}
