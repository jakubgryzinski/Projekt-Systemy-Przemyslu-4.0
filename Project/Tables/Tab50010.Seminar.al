table 50010 Seminar
{
    Caption = 'Seminar', Comment = 'pl-PL=Szkolenie';
    DataClassification = CustomerContent;
    LookupPageId = "Seminar List";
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

            trigger OnValidate()
            begin
                "Search Name" := UpperCase(Name);
            end;
        }
        field(3; "Seminar Duration"; Decimal)
        {
            Caption = 'Seminar Duration', Comment = 'pl-PL=Czas trwania';
            DecimalPlaces = 0:1;
            MinValue = 0;
        }
        field(4; "Minimum Participants"; Integer)
        {
            Caption = 'Minimum Participants', Comment = 'pl-PL=Min. liczba uczestników';
            MinValue = 0;
        }
        field(5; "Maximum Participants"; Integer)
        {
            Caption = 'Maximum Participants', Comment = 'pl-PL=Maks. liczba uczestników';
            MinValue = 0;
        }
        field(6; "Search Name"; Code[50])
        {
            Caption = 'Search Name', Comment = 'pl-PL=Nazwa szukana';
        }
        field(7; Blocked; Boolean)
        {
            Caption = 'Blocked', Comment = 'pl-PL=Zablokowane';
        }
        field(8; "Last Date Modified"; Date)
        {
            Caption = 'Last Date Modified', Comment = 'pl-PL=Data ostatniej modyfikacji';
            Editable = false;
        }
        field(9; "Seminar Price"; Decimal)
        {
            Caption = 'Seminar Price', Comment = 'pl-PL=Cena szkolenia';
            MinValue = 0;
        }
    }

    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    begin
        "Search Name" := UpperCase(Name);
        "Last Date Modified" := WorkDate();
    end;

    trigger OnModify()
    begin
        if Name <> xRec.Name then
            "Search Name" := UpperCase(Name);
        "Last Date Modified" := WorkDate();
    end;
}
