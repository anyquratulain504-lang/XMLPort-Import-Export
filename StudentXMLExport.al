xmlport 50124 MyXmlport
{
    Direction = Export;
    Format = VariableText;
    FieldSeparator = ',';
    FieldDelimiter = '"';
    TextEncoding = UTF8;
    schema
    {
        textelement(Root)
        {
            tableelement(Customer; Customer)
            {
                fieldelement(No; Customer."No.") { }
                fieldelement(Name; Customer.Name) { }
                fieldelement(City; Customer.City) { }
                fieldelement(Phone; Customer."Phone No.") { }
            }
        }
    }
    requestpage
    {
        layout
        {
            area(content)
            {
                group(GroupName)
                {
                    field(Name; Cust.Name)
                    {

                    }
                }
            }
        }
    }

    var
        Cust: Record Customer;
}