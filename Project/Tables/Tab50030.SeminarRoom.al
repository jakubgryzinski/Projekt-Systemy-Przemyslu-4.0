table 50030 "Seminar Room"
{
    Caption = 'Seminar Room', Comment = 'pl-PL=Sala szkoleniowa';
    DataClassification = CustomerContent;
    LookupPageId = "Seminar Room List";
    DataCaptionFields = Code, Name;

    fields
    {
        field(1; Code; Code[20])
        {
            Caption = 'Code', Comment = 'pl-PL=Kod';
        }
        field(2; Name; Text[50])
        {
            Caption = 'Name', Comment = 'pl-PL=Nazwa';
        }
        field(3; Address; Text[50])
        {
            Caption = 'Address', Comment = 'pl-PL=Adres';
        }
        field(4; "Address 2"; Text[50])
        {
            Caption = 'Address 2', Comment = 'pl-PL=Adres 2';
        }
        field(5; City; Text[30])
        {
            Caption = 'City', Comment = 'pl-PL=Miasto';
        }
        field(6; "Post Code"; Code[20])
        {
            Caption = 'Post Code', Comment = 'pl-PL=Kod pocztowy';
            TableRelation = "Post Code";
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                PostCode: Record "Post Code";
            begin
                PostCode.ValidatePostCode(City, "Post Code", "County", "Country/Region Code", GuiAllowed());
            end;
        }
        field(7; "Country/Region Code"; Code[10])
        {
            Caption = 'Country/Region Code', Comment = 'pl-PL=Kod kraju/regionu';
            TableRelation = "Country/Region";
        }
        field(8; "Phone No."; Text[30])
        {
            Caption = 'Phone No.', Comment = 'pl-PL=Nr telefonu';
        }
        field(9; "Fax No."; Text[30])
        {
            Caption = 'Fax No.', Comment = 'pl-PL=Nr faksu';
        }
        field(10; "Name 2"; Text[50])
        {
            Caption = 'Name 2', Comment = 'pl-PL=Nazwa 2';
        }
        field(11; "Maximum Participants"; Integer)
        {
            Caption = 'Maximum Participants', Comment = 'pl-PL=Maks. liczba uczestników';
        }
        field(12; "Internal/External"; Option)
        {
            Caption = 'Internal/External', Comment = 'pl-PL=Wewnętrzna/Zewnętrzna';
            OptionMembers = Internal,External;
            OptionCaption = 'Internal,External', Comment = 'pl-PL=Wewnętrzna,Zewnętrzna';
        }
    }

    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
    }

    var
        County: Text[30];
}
