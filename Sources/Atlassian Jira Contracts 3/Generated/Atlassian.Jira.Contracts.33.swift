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

extension AtlassianJiraContracts3.Priorityscheme.Priorities {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Available: Available.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts3.Priorityscheme.Priorities.Available.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PriorityWithSequencePage
        }
    }
}

extension AtlassianJiraContracts3.Priorityscheme.Priorities.Available: HTTP.Interface {}

extension AtlassianJiraContracts3.Priorityscheme.Priorities.Available.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/priorityscheme/priorities/available"
        HTTP.Query.form(AtlassianJiraContracts3.Priorityscheme.Priorities.Available.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts3.Priorityscheme.Priorities.Available {
    public enum Request {}
}

extension AtlassianJiraContracts3.Priorityscheme.Priorities.Available.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("schemeId")
        public var schemeId: String
        @Named("startAt")
        public var startAt: String?
        @Named("maxResults")
        public var maxResults: String?
        public var query: String?
        public var exclude: [String]?

        public init(schemeId: String, startAt: String? = nil, maxResults: String? = nil, query: String? = nil, exclude: [String]? = nil) {
            self.schemeId = schemeId
            self.startAt = startAt
            self.maxResults = maxResults
            self.query = query
            self.exclude = exclude
        }
    }
}
