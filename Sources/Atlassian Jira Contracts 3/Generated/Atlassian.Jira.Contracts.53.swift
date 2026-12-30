public import Atlassian_Jira_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AtlassianJiraContracts3.Project {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Version: Version.Interface, Sendable {
        public protocol Interface {
            func list(projectIdOrKey: String, _ query: AtlassianJiraContracts3.Project.Version.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.VersionPage
        }
    }
}

extension AtlassianJiraContracts3.Project.Version: HTTP.Interface {}

extension AtlassianJiraContracts3.Project.Version.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("rest/api/3/project/type/{}")
        "rest/api/3/project"
        \.projectIdOrKey
        "version"
        HTTP.Query.form(AtlassianJiraContracts3.Project.Version.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts3.Project.Version {
    public enum Request {}
}

extension AtlassianJiraContracts3.Project.Version.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("orderBy")
        public var orderBy: String?
        public var query: String?
        public var status: String?
        public var expand: String?

        public init(startAt: Int64? = nil, maxResults: Int32? = nil, orderBy: String? = nil, query: String? = nil, status: String? = nil, expand: String? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.orderBy = orderBy
            self.query = query
            self.status = status
            self.expand = expand
        }
    }
}
