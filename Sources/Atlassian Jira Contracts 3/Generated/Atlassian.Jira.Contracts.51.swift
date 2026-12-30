public import Atlassian_Jira_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension AtlassianJiraContracts3.Project {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roledetails: Roledetails.Interface, Sendable {
        public protocol Interface {
            func list(projectIdOrKey: String, _ query: AtlassianJiraContracts3.Project.Roledetails.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ProjectRoleDetails]
        }
    }
}

extension AtlassianJiraContracts3.Project.Roledetails: HTTP.Interface {}

extension AtlassianJiraContracts3.Project.Roledetails.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("rest/api/3/project/type/{}")
        "rest/api/3/project"
        \.projectIdOrKey
        "roledetails"
        HTTP.Query.form(AtlassianJiraContracts3.Project.Roledetails.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts3.Project.Roledetails {
    public enum Request {}
}

extension AtlassianJiraContracts3.Project.Roledetails.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("currentMember")
        public var currentMember: Bool?
        @Named("excludeConnectAddons")
        public var excludeConnectAddons: Bool?
        @Named("excludeOtherServiceRoles")
        public var excludeOtherServiceRoles: Bool?

        public init(currentMember: Bool? = nil, excludeConnectAddons: Bool? = nil, excludeOtherServiceRoles: Bool? = nil) {
            self.currentMember = currentMember
            self.excludeConnectAddons = excludeConnectAddons
            self.excludeOtherServiceRoles = excludeOtherServiceRoles
        }
    }
}
