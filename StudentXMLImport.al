xmlport 50125 "Student XML Import"
{
    Caption = 'Student XML Import';
    Direction = Import;
    Format = Xml;
    schema
    {
        textelement(RootNodeName)
        {
            tableelement(StudentTable; StudentTable)
            {
                AutoSave = true;
                AutoUpdate = false;
                AutoReplace = false;
                fieldelement(StudentID; StudentTable."Student ID") { }
                fieldelement(StudentName; StudentTable."Student Name") { }
                fieldelement(Age; StudentTable.Age) { }
                fieldelement(City; StudentTable.City) { }
                trigger OnBeforeInsertRecord()
                var
                    StudentRec: Record StudentTable;
                begin
                    if StudentTable."Student ID" = 0 then
                        CurrXMLport.Skip();
                    if StudentTable."Student Name" = '' then
                        Error('Student Name cannot be blank.');
                    if StudentRec.Get(StudentTable."Student ID") then
                        Error('Student %1 already exists.', StudentTable."Student ID");
                end;

                trigger OnAfterInsertRecord()
                begin
                    ImportedCount += 1;
                end;
            }
        }
    }
    requestpage
    {
        Caption = 'Student XML Import';
        layout
        {
            area(Content)
            {
                group(Options)
                { }
            }
        }
    }
    trigger OnPreXmlPort()
    begin
        ImportedCount := 0;
    end;

    trigger OnPostXmlPort()
    begin
        Message('%1 Student(s) Imported Successfully.', ImportedCount);
    end;

    var
        ImportedCount: Integer;
}