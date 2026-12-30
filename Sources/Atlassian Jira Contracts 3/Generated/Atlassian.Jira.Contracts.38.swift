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

extension AtlassianJiraContracts3.Project {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ query: AtlassianJiraContracts3.Project.Search.RequestValues.CallAsFunctionQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectPage
        }
    }
}

extension AtlassianJiraContracts3.Project.Search: HTTP.Interface {}

extension AtlassianJiraContracts3.Project.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/project/search"
        HTTP.Query.form(AtlassianJiraContracts3.Project.Search.RequestValues.CallAsFunctionQuery.self)
    }
}

extension AtlassianJiraContracts3.Project.Search {
    public enum RequestValues {}
}

extension AtlassianJiraContracts3.Project.Search.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("orderBy")
        public var orderBy: String?
        public var id: [Int64]?
        public var keys: [String]?
        public var query: String?
        @Named("typeKey")
        public var typeKey: String?
        @Named("categoryId")
        public var categoryId: Int64?
        public var action: AtlassianJiraContracts3.Project.Search.RequestValues.CallAsFunctionQuery.Action?
        public var expand: String?
        public var status: [AtlassianJiraContracts3.Project.Search.RequestValues.CallAsFunctionQuery.Status]?
        public var properties: [[String: String]]?
        @Named("propertyQuery")
        public var propertyQuery: String?
        @Named("nullsLast")
        public var nullsLast: Bool?

        public init(
            startAt: Int64? = nil,
            maxResults: Int32? = nil,
            orderBy: String? = nil,
            id: [Int64]? = nil,
            keys: [String]? = nil,
            query: String? = nil,
            typeKey: String? = nil,
            categoryId: Int64? = nil,
            action: AtlassianJiraContracts3.Project.Search.RequestValues.CallAsFunctionQuery.Action? = nil,
            expand: String? = nil,
            status: [AtlassianJiraContracts3.Project.Search.RequestValues.CallAsFunctionQuery.Status]? = nil,
            properties: [[String: String]]? = nil,
            propertyQuery: String? = nil,
            nullsLast: Bool? = nil
        ) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.orderBy = orderBy
            self.id = id
            self.keys = keys
            self.query = query
            self.typeKey = typeKey
            self.categoryId = categoryId
            self.action = action
            self.expand = expand
            self.status = status
            self.properties = properties
            self.propertyQuery = propertyQuery
            self.nullsLast = nullsLast
        }
    }
}

extension AtlassianJiraContracts3.Project.Search.RequestValues.CallAsFunctionQuery.Action {
    public var description: String { rawValue }
}

extension AtlassianJiraContracts3.Project.Search.RequestValues.CallAsFunctionQuery.Status {
    public var description: String { rawValue }
}

extension AtlassianJiraContracts3.Project.Search.RequestValues.CallAsFunctionQuery {
    public enum Action: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case view
        case browse
        case edit
        case create
    }
}

extension AtlassianJiraContracts3.Project.Search.RequestValues.CallAsFunctionQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case live
        case archived
        case deleted
    }
}
