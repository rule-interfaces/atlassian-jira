public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts3.Permissions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Check: Check.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AtlassianJiraContracts3.Permissions.Check.RequestValues.CallAsFunction) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.BulkPermissionGrants
        }
    }
}

extension AtlassianJiraContracts3.Permissions.Check: HTTP.Interface {}

extension AtlassianJiraContracts3.Permissions.Check.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/permissions/check"
        HTTP.Body.json(AtlassianJiraContracts3.Permissions.Check.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts3.Permissions.Check {
    public enum RequestValues {}
}

extension AtlassianJiraContracts3.Permissions.Check.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("globalPermissions")
        public var globalPermissions: [String]?
        @Named("projectPermissions")
        public var projectPermissions: [Atlassian.Jira.BulkProjectPermissions]?

        public init(accountId: String? = nil, globalPermissions: [String]? = nil, projectPermissions: [Atlassian.Jira.BulkProjectPermissions]? = nil) {
            self.accountId = accountId
            self.globalPermissions = globalPermissions
            self.projectPermissions = projectPermissions
        }
    }
}
