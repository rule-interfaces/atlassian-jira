import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PermissionGrantDTO: Hashable, Sendable, JSON.Coded {
        @Named("applicationAccess")
        public var applicationAccess: [String]?
        @Named("groupCustomFields")
        public var groupCustomFields: [String]?
        public var groups: [String]?
        @Named("permissionKeys")
        public var permissionKeys: [String]?
        @Named("projectRoles")
        public var projectRoles: [String]?
        @Named("specialGrants")
        public var specialGrants: [String]?
        @Named("userCustomFields")
        public var userCustomFields: [String]?
        public var users: [String]?

        public init(
            applicationAccess: [String]? = nil,
            groupCustomFields: [String]? = nil,
            groups: [String]? = nil,
            permissionKeys: [String]? = nil,
            projectRoles: [String]? = nil,
            specialGrants: [String]? = nil,
            userCustomFields: [String]? = nil,
            users: [String]? = nil
        ) {
            self.applicationAccess = applicationAccess
            self.groupCustomFields = groupCustomFields
            self.groups = groups
            self.permissionKeys = permissionKeys
            self.projectRoles = projectRoles
            self.specialGrants = specialGrants
            self.userCustomFields = userCustomFields
            self.users = users
        }
    }
}
