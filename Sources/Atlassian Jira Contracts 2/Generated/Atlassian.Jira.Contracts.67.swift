public import Atlassian_Jira_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension AtlassianJiraContracts2.Issuetype {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Project: Project.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts2.Issuetype.Project.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.IssueTypeDetails]
        }
    }
}

extension AtlassianJiraContracts2.Issuetype.Project: HTTP.Interface {}

extension AtlassianJiraContracts2.Issuetype.Project.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issuetype/project"
        HTTP.Query.form(AtlassianJiraContracts2.Issuetype.Project.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts2.Issuetype.Project {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issuetype.Project.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: Int64
        public var level: Int32?

        public init(projectId: Int64, level: Int32? = nil) {
            self.projectId = projectId
            self.level = level
        }
    }
}
