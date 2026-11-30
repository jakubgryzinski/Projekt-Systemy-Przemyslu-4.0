codeunit 50000 "Seminar Invoice"
{
    procedure CreateInvoices(var Registration: Record "Seminar Registration Header")
    var
        Header: Record "Seminar Registration Header";
        RegistrationLine: Record "Seminar Registration Line";
        CustomerLine: Record "Seminar Registration Line";
        Setup: Record "Sales & Receivables Setup";
        Account: Record "G/L Account";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        LineNo: Integer;
    begin
        Header.LockTable();
        Header.Get(Registration."No.");
        Header.TestField(Status, Header.Status::Finished);
        Header.TestField("Posting Date");
        Setup.Get();
        Setup.TestField("G/L Account No.");
        Account.Get(Setup."G/L Account No.");
        Account.TestField("Direct Posting", true);
        Account.TestField(Blocked, false);

        RegistrationLine.LockTable();
        RegistrationLine.SetRange("Seminar Registration No.", Header."No.");
        RegistrationLine.SetRange("To Invoice", true);
        RegistrationLine.SetRange("Invoice No.", '');
        while RegistrationLine.FindFirst() do begin
            RegistrationLine.TestField("Bill-to Customer No.");
            SalesHeader.Init();
            SalesHeader."Document Type" := SalesHeader."Document Type"::Invoice;
            SalesHeader."No." := '';
            SalesHeader.Insert(true);
            SalesHeader.Validate("Sell-to Customer No.", RegistrationLine."Bill-to Customer No.");
            SalesHeader.Validate("Bill-to Customer No.", RegistrationLine."Bill-to Customer No.");
            SalesHeader.Validate("Currency Code", '');
            SalesHeader.Validate("Posting Date", Header."Posting Date");
            SalesHeader.Validate("Document Date", Header."Posting Date");
            SalesHeader.Validate("Prices Including VAT", false);
            SalesHeader."External Document No." := Header."No.";
            SalesHeader.Modify(true);

            CustomerLine.CopyFilters(RegistrationLine);
            CustomerLine.SetRange("Bill-to Customer No.", RegistrationLine."Bill-to Customer No.");
            LineNo := 0;
            if CustomerLine.FindSet(true) then
                repeat
                    LineNo += 10000;
                    SalesLine.Init();
                    SalesLine."Document Type" := SalesHeader."Document Type";
                    SalesLine."Document No." := SalesHeader."No.";
                    SalesLine."Line No." := LineNo;
                    SalesLine.Insert(true);
                    SalesLine.Validate(Type, SalesLine.Type::"G/L Account");
                    SalesLine.Validate("No.", Setup."G/L Account No.");
                    SalesLine.Description := Header."Seminar Name";
                    SalesLine.Validate(Quantity, 1);
                    SalesLine.Validate("Unit Price", CustomerLine."Seminar Price");
                    SalesLine.Validate("Line Discount Amount", CustomerLine."Line Discount Amount");
                    SalesLine.Validate("Allow Invoice Disc.", false);
                    SalesLine.Modify(true);
                    CustomerLine."Invoice No." := SalesHeader."No.";
                    CustomerLine.Modify(true);
                until CustomerLine.Next() = 0;
        end;
    end;
}
