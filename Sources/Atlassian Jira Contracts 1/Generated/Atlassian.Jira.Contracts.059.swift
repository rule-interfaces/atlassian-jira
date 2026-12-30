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

extension AtlassianJiraContracts1.Dashboard {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ query: AtlassianJiraContracts1.Dashboard.Search.RequestValues.CallAsFunctionQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.DashboardPage
        }
    }
}

extension AtlassianJiraContracts1.Dashboard.Search: HTTP.Interface {}

extension AtlassianJiraContracts1.Dashboard.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/dashboard/search"
        HTTP.Query.form(AtlassianJiraContracts1.Dashboard.Search.RequestValues.CallAsFunctionQuery.self)
    }
}

extension AtlassianJiraContracts1.Dashboard.Search {
    public enum RequestValues {}
}

extension AtlassianJiraContracts1.Dashboard.Search.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        @Named("dashboardName")
        public var dashboardName: String?
        @Named("accountId")
        public var accountId: String?
        public var owner: String?
        public var groupname: String?
        @Named("groupId")
        public var groupId: String?
        @Named("projectId")
        public var projectId: Int64?
        @Named("orderBy")
        public var orderBy: String?
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        public var status: AtlassianJiraContracts1.Dashboard.Search.RequestValues.CallAsFunctionQuery.Status?
        public var expand: String?

        public init(
            dashboardName: String? = nil,
            accountId: String? = nil,
            owner: String? = nil,
            groupname: String? = nil,
            groupId: String? = nil,
            projectId: Int64? = nil,
            orderBy: String? = nil,
            startAt: Int64? = nil,
            maxResults: Int32? = nil,
            status: AtlassianJiraContracts1.Dashboard.Search.RequestValues.CallAsFunctionQuery.Status? = nil,
            expand: String? = nil
        ) {
            self.dashboardName = dashboardName
            self.accountId = accountId
            self.owner = owner
            self.groupname = groupname
            self.groupId = groupId
            self.projectId = projectId
            self.orderBy = orderBy
            self.startAt = startAt
            self.maxResults = maxResults
            self.status = status
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts1.Dashboard.Search.RequestValues.CallAsFunctionQuery.Status {
    public var description: String { rawValue }
}

extension AtlassianJiraContracts1.Dashboard.Search.RequestValues.CallAsFunctionQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
        case deleted
    }
}
