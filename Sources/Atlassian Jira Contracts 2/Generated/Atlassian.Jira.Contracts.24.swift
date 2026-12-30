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

extension AtlassianJiraContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InvalidJqlsAccessLog: InvalidJqlsAccessLog.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts2.InvalidJqlsAccessLog.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.AuditPage
        }
    }
}

extension AtlassianJiraContracts2.InvalidJqlsAccessLog: HTTP.Interface {}

extension AtlassianJiraContracts2.InvalidJqlsAccessLog.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/invalid-jqls-access-log"
        HTTP.Query.form(AtlassianJiraContracts2.InvalidJqlsAccessLog.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts2.InvalidJqlsAccessLog {
    public enum Request {}
}

extension AtlassianJiraContracts2.InvalidJqlsAccessLog.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("userAccountId")
        public var userAccountId: String?
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("maxResults")
        public var maxResults: Int32?

        public init(userAccountId: String? = nil, nextPageToken: String? = nil, maxResults: Int32? = nil) {
            self.userAccountId = userAccountId
            self.nextPageToken = nextPageToken
            self.maxResults = maxResults
        }
    }
}
