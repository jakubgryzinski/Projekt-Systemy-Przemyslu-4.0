table 50050 "Seminar Registration Line"
{
    Caption = 'Seminar Registration Line', Comment = 'pl-PL=Wiersz rejestracji szkolenia';
    DataClassification = CustomerContent;
    DataCaptionFields = "Seminar Registration No.", "Line No.";

    fields
    {
        field(1; "Seminar Registration No."; Code[20])
        {
            Caption = 'Seminar Registration No.', Comment = 'pl-PL=Nr rejestracji szkolenia';
            TableRelation = "Seminar Registration Header";
            Editable = false;
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.', Comment = 'pl-PL=Nr wiersza';
            Editable = false;
        }
        field(3; "Bill-to Customer No."; Code[20])
        {
            Caption = 'Bill-to Customer No.', Comment = 'pl-PL=Nr odbiorcy faktury';
            TableRelation = Customer;

            trigger OnValidate()
            var
                StoredLine: Record "Seminar Registration Line";
                Header: Record "Seminar Registration Header";
            begin
                if "Bill-to Customer No." = xRec."Bill-to Customer No." then
                    exit;
                GetLockedHeader(Header);
                if StoredLine.Get("Seminar Registration No.", "Line No.") then
                    StoredLine.TestField(Registered, false);
                TestField(Registered, false);
                "Participant Contact No." := '';
                CalcFields("Participant Name");
            end;
        }
        field(4; "Participant Contact No."; Code[20])
        {
            Caption = 'Participant Contact No.', Comment = 'pl-PL=Nr kontaktu uczestnika';
            TableRelation = Contact;

            trigger OnLookup()
            var
                Contact: Record Contact;
            begin
                FilterContacts(Contact);
                if Page.RunModal(Page::"Contact List", Contact) = Action::LookupOK then
                    Validate("Participant Contact No.", Contact."No.");
            end;

            trigger OnValidate()
            begin
                CheckContact();
                CalcFields("Participant Name");
            end;
        }
        field(5; "Participant Name"; Text[100])
        {
            Caption = 'Participant Name', Comment = 'pl-PL=Nazwa uczestnika';
            FieldClass = FlowField;
            CalcFormula = lookup(Contact.Name where("No." = field("Participant Contact No.")));
            Editable = false;
        }
        field(6; "Register Date"; Date)
        {
            Caption = 'Register Date', Comment = 'pl-PL=Data rejestracji';
            Editable = false;
        }
        field(7; "To Invoice"; Boolean)
        {
            Caption = 'To Invoice', Comment = 'pl-PL=Do fakturowania';
            InitValue = false;
        }
        field(8; Participated; Boolean)
        {
            Caption = 'Participated', Comment = 'pl-PL=Uczestniczył';
        }
        field(9; "Confirmation Date"; Date)
        {
            Caption = 'Confirmation Date', Comment = 'pl-PL=Data potwierdzenia';
        }
        field(10; "Seminar Price"; Decimal)
        {
            Caption = 'Seminar Price', Comment = 'pl-PL=Cena szkolenia';
            AutoFormatType = 2;
            MinValue = 0;

            trigger OnValidate()
            begin
                CalculateFromPercent();
                PriceInitialized := true;
            end;
        }
        field(11; "Line Discount %"; Decimal)
        {
            Caption = 'Line Discount %', Comment = 'pl-PL=Rabat wiersza (%)';
            DecimalPlaces = 0:5;
            MinValue = 0;
            MaxValue = 100;

            trigger OnValidate()
            begin
                CalculateFromPercent();
            end;
        }
        field(12; "Line Discount Amount"; Decimal)
        {
            Caption = 'Line Discount Amount', Comment = 'pl-PL=Kwota rabatu wiersza';
            AutoFormatType = 1;
            MinValue = 0;

            trigger OnValidate()
            begin
                CheckRange("Line Discount Amount");
                "Line Discount Amount" := Round("Line Discount Amount", AmountPrecision());
                CalculateFromDiscount();
            end;
        }
        field(13; Amount; Decimal)
        {
            Caption = 'Amount', Comment = 'pl-PL=Kwota';
            AutoFormatType = 1;
            MinValue = 0;

            trigger OnValidate()
            begin
                CheckRange(Amount);
                Amount := Round(Amount, AmountPrecision());
                "Line Discount Amount" := Round("Seminar Price", AmountPrecision()) - Amount;
                CalculateFromDiscount();
            end;
        }
        field(14; Registered; Boolean)
        {
            Caption = 'Registered', Comment = 'pl-PL=Zarejestrowane';

            trigger OnValidate()
            var
                Header: Record "Seminar Registration Header";
            begin
                GetLockedHeader(Header);
                CheckRegistration(Header);
            end;
        }
        field(15; "Invoice No."; Code[20])
        {
            Caption = 'Invoice No.', Comment = 'pl-PL=Nr faktury';
            TableRelation = "Sales Header"."No." where("Document Type" = const(Invoice));
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Seminar Registration No.", "Line No.")
        {
            Clustered = true;
            SumIndexFields = Amount;
        }
    }

    trigger OnInsert()
    var
        Header: Record "Seminar Registration Header";
        LastLine: Record "Seminar Registration Line";
    begin
        if "Seminar Registration No." = '' then
            "Seminar Registration No." := GetRangeMax("Seminar Registration No.");
        GetLockedHeader(Header);
        if "Line No." = 0 then begin
            LastLine.SetRange("Seminar Registration No.", "Seminar Registration No.");
            if LastLine.FindLast() then
                "Line No." := LastLine."Line No.";
            "Line No." += 10000;
        end;
        if not PriceInitialized then
            InitializePrice();
        CheckContact();
        CheckRegistration(Header);
        PriceInitialized := false;
    end;

    trigger OnModify()
    var
        Header: Record "Seminar Registration Header";
        StoredLine: Record "Seminar Registration Line";
    begin
        GetLockedHeader(Header);
        StoredLine.Get("Seminar Registration No.", "Line No.");
        if "Bill-to Customer No." <> StoredLine."Bill-to Customer No." then
            StoredLine.TestField(Registered, false);
        CheckContact();
        if not AmountsConsistent() then
            if ("Seminar Price" <> StoredLine."Seminar Price") or
               ("Line Discount %" <> StoredLine."Line Discount %") then
                CalculateFromPercent()
            else
                if "Line Discount Amount" <> StoredLine."Line Discount Amount" then
                    CalculateFromDiscount()
                else
                    Validate(Amount);
        CheckRegistration(Header);
        PriceInitialized := false;
    end;

    trigger OnDelete()
    var
        Header: Record "Seminar Registration Header";
        StoredLine: Record "Seminar Registration Line";
    begin
        GetLockedHeader(Header);
        StoredLine.Get("Seminar Registration No.", "Line No.");
        StoredLine.TestField(Registered, false);
        TestField(Registered, false);
    end;

    trigger OnRename()
    begin
        Error(RenameErr);
    end;

    procedure InitializePrice()
    var
        Header: Record "Seminar Registration Header";
    begin
        if ("Seminar Registration No." = '') and (GetFilter("Seminar Registration No.") <> '') then
            "Seminar Registration No." := GetRangeMax("Seminar Registration No.");
        if not Header.Get("Seminar Registration No.") then
            exit;
        Validate("Seminar Price", Header."Seminar Price");
    end;

    local procedure GetLockedHeader(var Header: Record "Seminar Registration Header")
    begin
        TestField("Seminar Registration No.");
        Header.LockTable();
        Header.Get("Seminar Registration No.");
    end;

    local procedure CheckRegistration(var Header: Record "Seminar Registration Header")
    var
        StoredLine: Record "Seminar Registration Line";
        AdditionalParticipants: Integer;
    begin
        if not Registered then
            exit;
        AdditionalParticipants := 1;
        if StoredLine.Get("Seminar Registration No.", "Line No.") then
            if StoredLine.Registered then
                AdditionalParticipants := 0;
        Header.CheckCapacity(AdditionalParticipants);
        if "Register Date" = 0D then
            "Register Date" := WorkDate();
    end;

    local procedure CalculateFromPercent()
    begin
        if ("Seminar Price" < 0) or ("Line Discount %" < 0) or ("Line Discount %" > 100) then
            Error(DiscountErr);
        "Line Discount Amount" := Round("Seminar Price" * "Line Discount %" / 100, AmountPrecision());
        Amount := Round("Seminar Price", AmountPrecision()) - "Line Discount Amount";
    end;

    local procedure CalculateFromDiscount()
    begin
        CheckRange("Line Discount Amount");
        "Line Discount Amount" := Round("Line Discount Amount", AmountPrecision());
        "Line Discount %" := DiscountPercent();
        Amount := Round("Seminar Price", AmountPrecision()) - "Line Discount Amount";
    end;

    local procedure DiscountPercent(): Decimal
    begin
        if ("Seminar Price" = 0) or ("Line Discount Amount" = 0) then
            exit(0);
        if "Line Discount Amount" = Round("Seminar Price", AmountPrecision()) then
            exit(100);
        exit(Round("Line Discount Amount" / "Seminar Price" * 100, 0.00001));
    end;

    local procedure AmountsConsistent(): Boolean
    begin
        if ("Seminar Price" < 0) or ("Line Discount %" < 0) or ("Line Discount %" > 100) or
           ("Line Discount Amount" < 0) or
           ("Line Discount Amount" > Round("Seminar Price", AmountPrecision())) then
            exit(false);
        if Amount <> Round("Seminar Price", AmountPrecision()) - "Line Discount Amount" then
            exit(false);
        // Either percentage or monetary input can be authoritative after rounding.
        exit(("Line Discount Amount" = Round("Seminar Price" * "Line Discount %" / 100, AmountPrecision())) or
             ("Line Discount %" = DiscountPercent()));
    end;

    local procedure CheckRange(Value: Decimal)
    begin
        if ("Seminar Price" < 0) or (Value < 0) or (Value > Round("Seminar Price", AmountPrecision())) then
            Error(DiscountErr);
    end;

    local procedure AmountPrecision(): Decimal
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
    begin
        if GeneralLedgerSetup.Get() then
            if GeneralLedgerSetup."Amount Rounding Precision" > 0 then
                exit(GeneralLedgerSetup."Amount Rounding Precision");
        exit(0.01);
    end;

    local procedure CheckContact()
    var
        Customer: Record Customer;
        Contact: Record Contact;
        BusinessRelation: Record "Contact Business Relation";
    begin
        if "Bill-to Customer No." <> '' then
            Customer.Get("Bill-to Customer No.");
        if "Participant Contact No." = '' then
            exit;
        TestField("Bill-to Customer No.");
        Contact.Get("Participant Contact No.");
        BusinessRelation.SetRange("Link to Table", BusinessRelation."Link to Table"::Customer);
        BusinessRelation.SetRange("No.", "Bill-to Customer No.");
        BusinessRelation.SetRange("Contact No.", Contact."No.");
        if not BusinessRelation.IsEmpty() then
            exit;
        if Contact."Company No." <> '' then begin
            BusinessRelation.SetRange("Contact No.", Contact."Company No.");
            if not BusinessRelation.IsEmpty() then
                exit;
        end;
        Error(ContactErr);
    end;

    local procedure FilterContacts(var Contact: Record Contact)
    var
        Customer: Record Customer;
        RelatedContact: Record Contact;
        BusinessRelation: Record "Contact Business Relation";
    begin
        TestField("Bill-to Customer No.");
        Customer.Get("Bill-to Customer No.");
        Contact.Reset();
        Contact.ClearMarks();
        BusinessRelation.SetRange("Link to Table", BusinessRelation."Link to Table"::Customer);
        BusinessRelation.SetRange("No.", Customer."No.");
        if BusinessRelation.FindSet() then
            repeat
                if Contact.Get(BusinessRelation."Contact No.") then
                    Contact.Mark(true);
                RelatedContact.SetRange("Company No.", BusinessRelation."Contact No.");
                if RelatedContact.FindSet() then
                    repeat
                        Contact.Get(RelatedContact."No.");
                        Contact.Mark(true);
                    until RelatedContact.Next() = 0;
            until BusinessRelation.Next() = 0;
        Contact.MarkedOnly(true);
    end;

    var
        PriceInitialized: Boolean;
        RenameErr: Label 'The registration number and line number of an existing line cannot be changed.', Comment = 'pl-PL=Nie można zmienić numeru rejestracji ani numeru istniejącego wiersza.';
        DiscountErr: Label 'The price must not be negative. The discount must be between 0 and 100 percent, and the discount amount and amount must be between zero and the price.', Comment = 'pl-PL=Cena nie może być ujemna. Rabat musi mieścić się w zakresie od 0 do 100 procent, a kwota rabatu i kwota wiersza od zera do ceny.';
        ContactErr: Label 'The participant contact must be linked to the bill-to customer through a contact business relation.', Comment = 'pl-PL=Kontakt uczestnika musi być powiązany z odbiorcą faktury przez powiązanie biznesowe kontaktu.';
}
