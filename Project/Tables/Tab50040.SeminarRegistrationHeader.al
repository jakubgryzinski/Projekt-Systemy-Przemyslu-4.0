table 50040 "Seminar Registration Header"
{
    Caption = 'Seminar Registration Header', Comment = 'pl-PL=Nagłówek rejestracji szkolenia';
    DataClassification = CustomerContent;
    LookupPageId = "Seminar Registration List";
    DataCaptionFields = "No.", "Seminar Name";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.', Comment = 'pl-PL=Nr';
        }
        field(2; "Starting Date"; Date)
        {
            Caption = 'Starting Date', Comment = 'pl-PL=Data początkowa';

            trigger OnValidate()
            begin
                if "Starting Date" <> xRec."Starting Date" then
                    TestField(Status, Status::Planning);
            end;
        }
        field(3; "Seminar Code"; Code[20])
        {
            Caption = 'Seminar Code', Comment = 'pl-PL=Kod szkolenia';
            TableRelation = Seminar where(Blocked = const(false));

            trigger OnValidate()
            var
                Seminar: Record Seminar;
            begin
                if "Seminar Code" = xRec."Seminar Code" then
                    exit;
                LockRegistration();
                CheckSeminarChange();
                if "Seminar Code" <> '' then begin
                    Seminar.Get("Seminar Code");
                    Seminar.TestField(Blocked, false);
                end;
                "Seminar Name" := Seminar.Name;
                "Seminar Duration" := Seminar."Seminar Duration";
                "Minimum Participants" := Seminar."Minimum Participants";
                Validate("Maximum Participants", Seminar."Maximum Participants");
                Validate("Seminar Price", Seminar."Seminar Price");
            end;
        }
        field(4; "Seminar Name"; Text[50])
        {
            Caption = 'Seminar Name', Comment = 'pl-PL=Nazwa szkolenia';
        }
        field(5; "Instructor Code"; Code[20])
        {
            Caption = 'Instructor Code', Comment = 'pl-PL=Kod instruktora';
            TableRelation = Instructor;

            trigger OnValidate()
            begin
                CalcFields("Instructor Name");
            end;
        }
        field(6; "Instructor Name"; Text[100])
        {
            Caption = 'Instructor Name', Comment = 'pl-PL=Nazwa instruktora';
            FieldClass = FlowField;
            CalcFormula = lookup(Instructor.Name where(Code = field("Instructor Code")));
            Editable = false;
        }
        field(7; Status; Option)
        {
            Caption = 'Status', Comment = 'pl-PL=Stan';
            OptionMembers = Planning,Registration,Finished,Cancelled;
            OptionCaption = 'Planning,Registration,Finished,Cancelled', Comment = 'pl-PL=Planowanie,Rejestracja,Zakończone,Anulowane';
        }
        field(8; "Seminar Duration"; Decimal)
        {
            Caption = 'Seminar Duration', Comment = 'pl-PL=Czas trwania szkolenia';
            DecimalPlaces = 0:1;
            MinValue = 0;
        }
        field(9; "Minimum Participants"; Integer)
        {
            Caption = 'Minimum Participants', Comment = 'pl-PL=Min. liczba uczestników';
            MinValue = 0;
        }
        field(10; "Maximum Participants"; Integer)
        {
            Caption = 'Maximum Participants', Comment = 'pl-PL=Maks. liczba uczestników';
            MinValue = 0;

            trigger OnValidate()
            begin
                CheckCapacity(0);
            end;
        }
        field(11; "Seminar Room Code"; Code[20])
        {
            Caption = 'Seminar Room Code', Comment = 'pl-PL=Kod sali szkoleniowej';
            TableRelation = "Seminar Room";

            trigger OnValidate()
            var
                SeminarRoom: Record "Seminar Room";
            begin
                if "Seminar Room Code" <> '' then
                    SeminarRoom.Get("Seminar Room Code");
                CheckCapacity(0);
                "Seminar Room Name" := SeminarRoom.Name;
                "Seminar Room Address" := SeminarRoom.Address;
                "Seminar Room Address 2" := SeminarRoom."Address 2";
                "Seminar Room Post Code" := SeminarRoom."Post Code";
                "Seminar Room City" := SeminarRoom.City;
                "Seminar Room Phone No." := SeminarRoom."Phone No.";
            end;
        }
        field(12; "Seminar Room Name"; Text[50])
        {
            Caption = 'Seminar Room Name', Comment = 'pl-PL=Nazwa sali szkoleniowej';
        }
        field(13; "Seminar Room Address"; Text[50])
        {
            Caption = 'Seminar Room Address', Comment = 'pl-PL=Adres sali szkoleniowej';
        }
        field(14; "Seminar Room Address 2"; Text[50])
        {
            Caption = 'Seminar Room Address 2', Comment = 'pl-PL=Adres 2 sali szkoleniowej';
        }
        field(15; "Seminar Room Post Code"; Code[20])
        {
            Caption = 'Seminar Room Post Code', Comment = 'pl-PL=Kod pocztowy sali szkoleniowej';
            TableRelation = "Post Code";
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                PostCode: Record "Post Code";
            begin
                PostCode.ValidatePostCode("Seminar Room City", "Seminar Room Post Code", County, CountryCode, GuiAllowed());
            end;
        }
        field(16; "Seminar Room City"; Text[30])
        {
            Caption = 'Seminar Room City', Comment = 'pl-PL=Miasto sali szkoleniowej';
        }
        field(17; "Seminar Room Phone No."; Text[30])
        {
            Caption = 'Seminar Room Phone No.', Comment = 'pl-PL=Telefon sali szkoleniowej';
        }
        field(18; "Posting Date"; Date)
        {
            Caption = 'Posting Date', Comment = 'pl-PL=Data księgowania';
        }
        field(19; "Seminar Price"; Decimal)
        {
            Caption = 'Seminar Price', Comment = 'pl-PL=Cena szkolenia';
            MinValue = 0;

            trigger OnValidate()
            var
                RegistrationLine: Record "Seminar Registration Line";
            begin
                if ("Seminar Price" = xRec."Seminar Price") or (Status = Status::Cancelled) then
                    exit;
                LockRegistration();
                RegistrationLine.SetRange("Seminar Registration No.", "No.");
                RegistrationLine.SetRange(Registered, false);
                if RegistrationLine.IsEmpty() then
                    exit;
                // Background callers leave existing prices unchanged: no implicit consent.
                if not GuiAllowed() then
                    exit;
                if not Confirm(UpdatePricesQst, false) then
                    exit;
                if RegistrationLine.FindSet(true) then
                    repeat
                        RegistrationLine.Validate("Seminar Price", "Seminar Price");
                        RegistrationLine.Modify(true);
                    until RegistrationLine.Next() = 0;
                CalcFields(Amount);
            end;
        }
        field(20; Amount; Decimal)
        {
            Caption = 'Amount', Comment = 'pl-PL=Kwota';
            FieldClass = FlowField;
            CalcFormula = sum("Seminar Registration Line".Amount where("Seminar Registration No." = field("No.")));
            Editable = false;
            AutoFormatType = 1;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    begin
        TestField("No.");
        "Posting Date" := WorkDate();
        CheckValues();
        CheckCapacity(0);
    end;

    trigger OnModify()
    var
        StoredHeader: Record "Seminar Registration Header";
        Seminar: Record Seminar;
    begin
        StoredHeader.LockTable();
        StoredHeader.Get("No.");
        CheckValues();
        if "Starting Date" <> StoredHeader."Starting Date" then
            TestField(Status, Status::Planning);
        if "Seminar Code" <> StoredHeader."Seminar Code" then begin
            CheckSeminarChange();
            if "Seminar Code" <> '' then begin
                Seminar.Get("Seminar Code");
                Seminar.TestField(Blocked, false);
            end;
        end;
        CheckCapacity(0);
    end;

    trigger OnDelete()
    var
        StoredHeader: Record "Seminar Registration Header";
        RegistrationLine: Record "Seminar Registration Line";
    begin
        StoredHeader.LockTable();
        StoredHeader.Get("No.");
        StoredHeader.TestField(Status, Status::Planning);
        TestField(Status, Status::Planning);
        RegistrationLine.SetRange("Seminar Registration No.", "No.");
        RegistrationLine.DeleteAll(true);
    end;

    trigger OnRename()
    begin
        Error(RenameErr);
    end;

    // All registration writers lock/read the header before reading or writing lines.
    // Keep the lock until the caller's transaction completes; never COMMIT here.
    procedure CheckCapacity(AdditionalParticipants: Integer)
    var
        RegistrationLine: Record "Seminar Registration Line";
        SeminarRoom: Record "Seminar Room";
        ParticipantCount: Integer;
        Capacity: Integer;
    begin
        LockRegistration();
        if AdditionalParticipants < 0 then
            Error(AdditionalParticipantsErr);
        if "Maximum Participants" < 0 then
            FieldError("Maximum Participants");
        RegistrationLine.SetRange("Seminar Registration No.", "No.");
        RegistrationLine.SetRange(Registered, true);
        ParticipantCount := RegistrationLine.Count() + AdditionalParticipants;
        Capacity := "Maximum Participants";
        if ParticipantCount > 0 then
            TestField("Seminar Room Code");
        if "Seminar Room Code" <> '' then begin
            SeminarRoom.LockTable();
            SeminarRoom.Get("Seminar Room Code");
            if SeminarRoom."Maximum Participants" < Capacity then
                Capacity := SeminarRoom."Maximum Participants";
        end;
        if ParticipantCount > Capacity then
            Error(CapacityErr, ParticipantCount, Capacity);
    end;

    local procedure LockRegistration()
    var
        StoredHeader: Record "Seminar Registration Header";
    begin
        StoredHeader.LockTable();
        // A new header does not yet exist; retain this record's proposed values.
        if not StoredHeader.Get("No.") then
            exit;
    end;

    local procedure CheckValues()
    var
        Seminar: Record Seminar;
        Instructor: Record Instructor;
        StoredHeader: Record "Seminar Registration Header";
    begin
        if "Seminar Duration" < 0 then
            FieldError("Seminar Duration");
        if "Minimum Participants" < 0 then
            FieldError("Minimum Participants");
        if "Seminar Price" < 0 then
            FieldError("Seminar Price");
        if "Seminar Code" <> '' then begin
            Seminar.Get("Seminar Code");
            if not StoredHeader.Get("No.") then
                Seminar.TestField(Blocked, false);
        end;
        if "Instructor Code" <> '' then
            Instructor.Get("Instructor Code");
    end;

    local procedure CheckSeminarChange()
    var
        RegistrationLine: Record "Seminar Registration Line";
    begin
        RegistrationLine.SetRange("Seminar Registration No.", "No.");
        RegistrationLine.SetRange(Registered, true);
        if not RegistrationLine.IsEmpty() then
            Error(RegisteredSeminarErr);
    end;

    var
        County: Text[30];
        CountryCode: Code[10];
        AdditionalParticipantsErr: Label 'The additional participant count must not be negative.', Comment = 'pl-PL=Liczba dodatkowych uczestników nie może być ujemna.';
        UpdatePricesQst: Label 'Update the seminar price on all unregistered lines?', Comment = 'pl-PL=Czy zaktualizować cenę szkolenia we wszystkich niezarejestrowanych wierszach?';
        RenameErr: Label 'The seminar registration number cannot be changed.', Comment = 'pl-PL=Nie można zmienić numeru rejestracji szkolenia.';
        RegisteredSeminarErr: Label 'The seminar cannot be changed while registered participants exist.', Comment = 'pl-PL=Nie można zmienić szkolenia, gdy istnieją zarejestrowani uczestnicy.';
        CapacityErr: Label 'The number of registered participants (%1) exceeds the available capacity (%2).', Comment = 'pl-PL=Liczba zarejestrowanych uczestników (%1) przekracza dostępną liczbę miejsc (%2).';
}
