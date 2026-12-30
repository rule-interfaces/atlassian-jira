public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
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

extension AtlassianJiraContracts1.Field.Association {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Project: Project.Interface, Sendable {
        public protocol Interface {
            func list(fieldId: String, _ query: AtlassianJiraContracts1.Field.Association.Project.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FieldProjectAssociationPage
        }
    }
}

extension AtlassianJiraContracts1.Field.Association.Project: HTTP.Interface {}

extension AtlassianJiraContracts1.Field.Association.Project.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/field"
        \.fieldId
        "association/project"
        HTTP.Query.form(AtlassianJiraContracts1.Field.Association.Project.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts1.Field.Association.Project {
    public enum Request {}
}

extension AtlassianJiraContracts1.Field.Association.Project.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?

        public init(startAt: Int64? = nil, maxResults: Int32? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
        }
    }
}
