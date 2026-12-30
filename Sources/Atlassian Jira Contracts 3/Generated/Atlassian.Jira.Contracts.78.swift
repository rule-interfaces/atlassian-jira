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

extension AtlassianJiraContracts3.Resolution {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ query: AtlassianJiraContracts3.Resolution.Search.RequestValues.CallAsFunctionQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ResolutionPage
        }
    }
}

extension AtlassianJiraContracts3.Resolution.Search: HTTP.Interface {}

extension AtlassianJiraContracts3.Resolution.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/resolution/search"
        HTTP.Query.form(AtlassianJiraContracts3.Resolution.Search.RequestValues.CallAsFunctionQuery.self)
    }
}

extension AtlassianJiraContracts3.Resolution.Search {
    public enum RequestValues {}
}

extension AtlassianJiraContracts3.Resolution.Search.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: String?
        @Named("maxResults")
        public var maxResults: String?
        public var id: [String]?
        @Named("onlyDefault")
        public var onlyDefault: Bool?

        public init(startAt: String? = nil, maxResults: String? = nil, id: [String]? = nil, onlyDefault: Bool? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.id = id
            self.onlyDefault = onlyDefault
        }
    }
}
