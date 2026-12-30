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

extension AtlassianJiraContracts1.Field.Search {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Trashed: Trashed.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts1.Field.Search.Trashed.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FieldPage
        }
    }
}

extension AtlassianJiraContracts1.Field.Search.Trashed: HTTP.Interface {}

extension AtlassianJiraContracts1.Field.Search.Trashed.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/field/search/trashed"
        HTTP.Query.form(AtlassianJiraContracts1.Field.Search.Trashed.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts1.Field.Search.Trashed {
    public enum Request {}
}

extension AtlassianJiraContracts1.Field.Search.Trashed.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        public var id: [String]?
        public var query: String?
        public var expand: String?
        @Named("orderBy")
        public var orderBy: String?

        public init(startAt: Int64? = nil, maxResults: Int32? = nil, id: [String]? = nil, query: String? = nil, expand: String? = nil, orderBy: String? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.id = id
            self.query = query
            self.expand = expand
            self.orderBy = orderBy
        }
    }
}
