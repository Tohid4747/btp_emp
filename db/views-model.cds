namespace v;

using {cuid} from '@sap/cds/common';

@cds.persistence.exists
entity EMPLOYEEVIEW:cuid{
      Name       : String(255);
    EMAIL_ID   : String(255);
    DEPARTMENT : String(30);

}