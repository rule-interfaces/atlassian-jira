public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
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

extension AtlassianJiraContracts4.Webhook {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Failed: Failed.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts4.Webhook.Failed.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FailedWebhooks
        }
    }
}

extension AtlassianJiraContracts4.Webhook.Failed: HTTP.Interface {}

extension AtlassianJiraContracts4.Webhook.Failed.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/webhook/failed"
        HTTP.Query.form(AtlassianJiraContracts4.Webhook.Failed.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts4.Webhook.Failed {
    public enum Request {}
}

extension AtlassianJiraContracts4.Webhook.Failed.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("maxResults")
        public var maxResults: Int32?
        public var after: Int64?

        public init(maxResults: Int32? = nil, after: Int64? = nil) {
            self.maxResults = maxResults
            self.after = after
        }
    }
}
