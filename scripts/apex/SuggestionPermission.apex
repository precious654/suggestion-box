PermissionSet ps = new PermissionSet(
    Name = 'Suggestion_User',
    Label = 'Suggestion User',
    Description = 'Grants access to the Suggestion object'
);

insert ps;

System.debug(ps.Id);

ObjectPermissions objPerm = new ObjectPermissions(
    ParentId = ps.Id,
    SObjectType = 'Suggestion__c',
    PermissionsCreate = true,
    PermissionsRead = true,
    PermissionsEdit = true,
    PermissionsDelete = true,
    PermissionsViewAllRecords = true,
    PermissionsModifyAllRecords = true
);

insert objPerm;

List<String> fields = new List<String>{
    'Suggestion_Category__c',
    'Implemented_Date__c'
};

List<FieldPermissions> fieldPerms = new List<FieldPermissions>();

for(String fieldName: fields) {
    FieldPermissions fp = new FieldPermissions(
        ParentId = ps.Id,
        SObjectType = 'Suggestion__c',
        Field = 'Suggestion__c.' + fieldName,
        PermissionsRead = true,
        PermissionsEdit = true
    );

    fieldPerms.add(fp);
}

insert fieldPerms;

PermissionSetAssignment assignment = new PermissionSetAssignment(
    AssigneeId = UserInfo.getUserId(),
    PermissionSetId = ps.Id
);

insert assignment;