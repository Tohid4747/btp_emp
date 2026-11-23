using emp.app as ea from '../db/employee-dbmodel';
using v from '../db/views-model';
service EmployeeService{

    @odata.draft.enabled
    entity Employee as select from ea.EMPLOYEE;
    entity Department as select from ea.DEPARTMENT;
    entity CentralEmployees as select from ea.CENTRALEMPLOYEES;

}

//you can also add annotation here like

annotate EmployeeService.Employee with @(  //Design level annotation
UI:{
    //to add some columns 
    LineItem  : [
        {
            $Type : 'UI.DataField',
            Value : Name,//ADD THE ITEM TO DISPLAY
        },
        {
            $Type : 'UI.DataField',
            Value : EMAIL_ID,
        },
        {
            $Type : 'UI.DataField',
            Value :DEPARTMENT,
        },
        {
            $Type : 'UI.DataField',
            Value : createdAt,
        },
      
        {
            $Type : 'UI.DataField',
            Value :createdBy,
        },
       
        
    ],

    //Facet /grouped data open for end user to enter
    FieldGroup #BasicData : {
        $Type : 'UI.FieldGroupType',
        Data:[
           {
               $Type : 'UI.DataField',
               Value :Name ,
           },
           {
               $Type : 'UI.DataField',
               Value :EMAIL_ID,
           },
           {
               $Type : 'UI.DataField',
               Value :DEPARTMENT,
           },
        ],
    },
    FieldGroup #Admin : {
        $Type : 'UI.FieldGroupType',
        Data:[
          {
              $Type : 'UI.DataField',
              Value : createdBy,
          },
          {
              $Type : 'UI.DataField',
              Value : createdAt,
          },
          {
              $Type : 'UI.DataField',
              Value : modifiedAt,
          },
          {
              $Type : 'UI.DataField',
              Value : modifiedBy,
          },
          
        ],
    },

    Facets  : [
         {
            $Type : 'UI.ReferenceFacet',
            Target : '@UI.FieldGroup#BasicData',
            Label: 'General Information',
            ID:'idBasicData'
        },
    
        {
            $Type :'UI.ReferenceFacet',
            Target :'@UI.FieldGroup#Admin',
            Label:'Admin Data',
            ID:'idAdminData'
        }
       ,
    ],
}
)
{
    //Property level annotations
 EMAIL_ID @title : 'Email Id';
 DEPARTMENT @title : 'Department';

}