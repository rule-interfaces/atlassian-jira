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

extension AtlassianJiraContracts1.Field {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            var trashed: AtlassianJiraContracts1.Field.Search.Trashed { get }
            func callAsFunction(_ query: AtlassianJiraContracts1.Field.Search.RequestValues.CallAsFunctionQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FieldPage
        }
    }
}

extension AtlassianJiraContracts1.Field.Search: HTTP.Interface {}

extension AtlassianJiraContracts1.Field.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/field/search"
        HTTP.Query.form(AtlassianJiraContracts1.Field.Search.RequestValues.CallAsFunctionQuery.self)
    }
}

extension AtlassianJiraContracts1.Field.Search {
    public enum RequestValues {}
}

extension AtlassianJiraContracts1.Field.Search.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        public var type: [AtlassianJiraContracts1.Field.Search.RequestValues.CallAsFunctionQuery.TypeValue]?
        public var id: [String]?
        public var query: String?
        @Named("orderBy")
        public var orderBy: String?
        public var expand: String?
        @Named("projectIds")
        public var projectIds: [Int64]?

        public init(
            startAt: Int64? = nil,
            maxResults: Int32? = nil,
            type: [AtlassianJiraContracts1.Field.Search.RequestValues.CallAsFunctionQuery.TypeValue]? = nil,
            id: [String]? = nil,
            query: String? = nil,
            orderBy: String? = nil,
            expand: String? = nil,
            projectIds: [Int64]? = nil
        ) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.type = type
            self.id = id
            self.query = query
            self.orderBy = orderBy
            self.expand = expand
            self.projectIds = projectIds
        }
    }
}

extension AtlassianJiraContracts1.Field.Search.RequestValues.CallAsFunctionQuery.TypeValue {
    public var description: String { rawValue }
}

extension AtlassianJiraContracts1.Field.Search.RequestValues.CallAsFunctionQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case custom
        case system
    }
}
