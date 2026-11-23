namespace emp.app;

//Aspects-anything which has been define as a reusable entity block
//for id key generation
//to maintain-who/when/created/ changed the record
//Includes structure(ABAP)???

using {
    cuid,
    managed
} from '@sap/cds/common';

//Table Employee
entity EMPLOYEE : cuid, managed {
    //key ID :String(36);  // you 've to write some logic in node js to generate this id automatically
    Name       : String(255) @title: 'Name';
    EMAIL_ID   : String(255);
    DEPARTMENT : String(30);

}

//Table Department
entity DEPARTMENT : cuid {
    NAME : String(255);

}

@cds.persistence.exists //thsi specifies that the entity exits in the form of like synonym or other
entity CENTRALEMPLOYEES : cuid, managed {
    Name       : String(255);
    EMAIL_ID   : String(255);
    DEPARTMENT : String(30);

}

//Tables
//CDS Basics -CAP CDS
//Table name, column..label,pk/fk/..
//mandatory /assert


//Namespace -z/y
// CDS capabilities -
//Annotations - anything that starts with @title, @value,@mandatory, @<column>
