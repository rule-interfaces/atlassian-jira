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

extension AtlassianJiraContracts2.Filter {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ query: AtlassianJiraContracts2.Filter.Search.RequestValues.CallAsFunctionQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FilterDetailsPage
        }
    }
}

extension AtlassianJiraContracts2.Filter.Search: HTTP.Interface {}

extension AtlassianJiraContracts2.Filter.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/filter/search"
        HTTP.Query.form(AtlassianJiraContracts2.Filter.Search.RequestValues.CallAsFunctionQuery.self)
    }
}

extension AtlassianJiraContracts2.Filter.Search {
    public enum RequestValues {}
}

extension AtlassianJiraContracts2.Filter.Search.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        @Named("filterName")
        public var filterName: String?
        @Named("accountId")
        public var accountId: String?
        public var owner: String?
        public var groupname: String?
        @Named("groupId")
        public var groupId: String?
        @Named("projectId")
        public var projectId: Int64?
        public var id: [Int64]?
        @Named("orderBy")
        public var orderBy: String?
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        public var expand: String?
        @Named("overrideSharePermissions")
        public var overrideSharePermissions: Bool?
        @Named("isSubstringMatch")
        public var isSubstringMatch: Bool?

        public init(
            filterName: String? = nil,
            accountId: String? = nil,
            owner: String? = nil,
            groupname: String? = nil,
            groupId: String? = nil,
            projectId: Int64? = nil,
            id: [Int64]? = nil,
            orderBy: String? = nil,
            startAt: Int64? = nil,
            maxResults: Int32? = nil,
            expand: String? = nil,
            overrideSharePermissions: Bool? = nil,
            isSubstringMatch: Bool? = nil
        ) {
            self.filterName = filterName
            self.accountId = accountId
            self.owner = owner
            self.groupname = groupname
            self.groupId = groupId
            self.projectId = projectId
            self.id = id
            self.orderBy = orderBy
            self.startAt = startAt
            self.maxResults = maxResults
            self.expand = expand
            self.overrideSharePermissions = overrideSharePermissions
            self.isSubstringMatch = isSubstringMatch
        }
    }
}
