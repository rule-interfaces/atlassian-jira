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

extension AtlassianJiraContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Label: Label.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts3.Label.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.StringPage
        }
    }
}

extension AtlassianJiraContracts3.Label: HTTP.Interface {}

extension AtlassianJiraContracts3.Label.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/label"
        HTTP.Query.form(AtlassianJiraContracts3.Label.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts3.Label {
    public enum Request {}
}

extension AtlassianJiraContracts3.Label.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        public var query: String?
        public var scope: String?

        public init(startAt: Int64? = nil, maxResults: Int32? = nil, query: String? = nil, scope: String? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.query = query
            self.scope = scope
        }
    }
}
