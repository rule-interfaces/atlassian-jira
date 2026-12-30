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

extension AtlassianJiraContracts3.Priority {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ query: AtlassianJiraContracts3.Priority.Search.RequestValues.CallAsFunctionQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PriorityPage
        }
    }
}

extension AtlassianJiraContracts3.Priority.Search: HTTP.Interface {}

extension AtlassianJiraContracts3.Priority.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/priority/search"
        HTTP.Query.form(AtlassianJiraContracts3.Priority.Search.RequestValues.CallAsFunctionQuery.self)
    }
}

extension AtlassianJiraContracts3.Priority.Search {
    public enum RequestValues {}
}

extension AtlassianJiraContracts3.Priority.Search.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: String?
        @Named("maxResults")
        public var maxResults: String?
        public var id: [String]?
        @Named("projectId")
        public var projectId: [String]?
        @Named("priorityName")
        public var priorityName: String?
        @Named("onlyDefault")
        public var onlyDefault: Bool?
        public var expand: String?

        public init(startAt: String? = nil, maxResults: String? = nil, id: [String]? = nil, projectId: [String]? = nil, priorityName: String? = nil, onlyDefault: Bool? = nil, expand: String? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.id = id
            self.projectId = projectId
            self.priorityName = priorityName
            self.onlyDefault = onlyDefault
            self.expand = expand
        }
    }
}
