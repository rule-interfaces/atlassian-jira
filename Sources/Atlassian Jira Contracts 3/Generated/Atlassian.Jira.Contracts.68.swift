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
import JSON

extension AtlassianJiraContracts3.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fields: Fields.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts3.Projects.Fields.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectFieldPage
        }
    }
}

extension AtlassianJiraContracts3.Projects.Fields: HTTP.Interface {}

extension AtlassianJiraContracts3.Projects.Fields.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/projects/fields"
        HTTP.Query.form(AtlassianJiraContracts3.Projects.Fields.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts3.Projects.Fields {
    public enum Request {}
}

extension AtlassianJiraContracts3.Projects.Fields.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: [Int64]
        @Named("workTypeId")
        public var workTypeId: [Int64]
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("fieldId")
        public var fieldId: [String]?

        public init(projectId: [Int64], workTypeId: [Int64], startAt: Int64? = nil, maxResults: Int32? = nil, fieldId: [String]? = nil) {
            self.projectId = projectId
            self.workTypeId = workTypeId
            self.startAt = startAt
            self.maxResults = maxResults
            self.fieldId = fieldId
        }
    }
}
