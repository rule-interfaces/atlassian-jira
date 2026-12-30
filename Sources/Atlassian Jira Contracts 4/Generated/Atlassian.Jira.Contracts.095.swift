public import Atlassian_Jira_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AtlassianJiraContracts4.Worklog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Updated: Updated.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts4.Worklog.Updated.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ChangedWorklogs
        }
    }
}

extension AtlassianJiraContracts4.Worklog.Updated: HTTP.Interface {}

extension AtlassianJiraContracts4.Worklog.Updated.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/worklog/updated"
        HTTP.Query.form(AtlassianJiraContracts4.Worklog.Updated.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts4.Worklog.Updated {
    public enum Request {}
}

extension AtlassianJiraContracts4.Worklog.Updated.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var since: Int64?
        public var expand: String?

        public init(since: Int64? = nil, expand: String? = nil) {
            self.since = since
            self.expand = expand
        }
    }
}
