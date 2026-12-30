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

extension AtlassianJiraContracts3.Priorityscheme {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Priorities: Priorities.Interface, Sendable {
        public protocol Interface {
            var available: AtlassianJiraContracts3.Priorityscheme.Priorities.Available { get }
            func list(schemeId: String, _ query: AtlassianJiraContracts3.Priorityscheme.Priorities.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PriorityWithSequencePage
        }
    }
}

extension AtlassianJiraContracts3.Priorityscheme.Priorities: HTTP.Interface {}

extension AtlassianJiraContracts3.Priorityscheme.Priorities.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/priorityscheme"
        \.schemeId
        "priorities"
        HTTP.Query.form(AtlassianJiraContracts3.Priorityscheme.Priorities.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts3.Priorityscheme.Priorities {
    public enum Request {}
}

extension AtlassianJiraContracts3.Priorityscheme.Priorities.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: String?
        @Named("maxResults")
        public var maxResults: String?

        public init(startAt: String? = nil, maxResults: String? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
        }
    }
}
