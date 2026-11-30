table 50020 Instructor
{
    Caption = 'Instructor', Comment = 'pl-PL=Instruktor';
    DataClassification = CustomerContent;
    LookupPageId = "Instructor List";
    DataCaptionFields = Code, Name;

    fields
    {
        field(1; Code; Code[20])
        {
            Caption = 'Code', Comment = 'pl-PL=Kod';
        }
        field(2; Name; Text[100])
        {
            Caption = 'Name', Comment = 'pl-PL=Nazwa';
        }
        field(3; "Worker/Subcontractor"; Option)
        {
            Caption = 'Worker/Subcontractor', Comment = 'pl-PL=Pracownik/Podwykonawca';
            OptionMembers = Worker,Subcontractor;
            OptionCaption = 'Worker,Subcontractor', Comment = 'pl-PL=Pracownik,Podwykonawca';
        }
        field(4; "Resource No."; Code[20])
        {
            Caption = 'Resource No.', Comment = 'pl-PL=Nr zasobu';
            TableRelation = Resource where(Type = const(Person));

            trigger OnValidate()
            var
                Resource: Record Resource;
            begin
                if "Resource No." <> '' then begin
                    Resource.Get("Resource No.");
                    Resource.TestField(Type, Resource.Type::Person);
                end;
                if "Worker/Subcontractor" = "Worker/Subcontractor"::Worker then
                    Name := Resource.Name;
            end;
        }
        field(5; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.', Comment = 'pl-PL=Nr dostawcy';
            TableRelation = Vendor;

            trigger OnValidate()
            var
                Vendor: Record Vendor;
            begin
                if "Vendor No." <> '' then
                    Vendor.Get("Vendor No.");
                if "Worker/Subcontractor" = "Worker/Subcontractor"::Subcontractor then
                    Name := Vendor.Name;
            end;
        }
    }

    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
    }
}
