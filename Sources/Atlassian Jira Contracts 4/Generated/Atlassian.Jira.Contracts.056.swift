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
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhook: Webhook.Interface, Sendable {
        public protocol Interface {
            var failed: AtlassianJiraContracts4.Webhook.Failed { get }
            var refresh: AtlassianJiraContracts4.Webhook.Refresh { get }
            func list(_ query: AtlassianJiraContracts4.Webhook.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WebhookPage
            func create(_ request: AtlassianJiraContracts4.Webhook.Request.Create) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ContainerForRegisteredWebhooks
            func delete(_ request: AtlassianJiraContracts4.Webhook.Request.Delete) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts4.Webhook: HTTP.Interface {}

extension AtlassianJiraContracts4.Webhook.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/webhook"
        HTTP.Query.form(AtlassianJiraContracts4.Webhook.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts4.Webhook.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/webhook"
        HTTP.Body.json(AtlassianJiraContracts4.Webhook.Request.Create.self)
    }
}

extension AtlassianJiraContracts4.Webhook.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/webhook"
        HTTP.Body.json(AtlassianJiraContracts4.Webhook.Request.Delete.self)
    }
}

extension AtlassianJiraContracts4.Webhook {
    public enum Request {}
}

extension AtlassianJiraContracts4.Webhook.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?

        public init(startAt: Int64? = nil, maxResults: Int32? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
        }
    }
}

extension AtlassianJiraContracts4.Webhook.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var webhooks: [Atlassian.Jira.WebhookDetails]

        public init(url: String, webhooks: [Atlassian.Jira.WebhookDetails]) {
            self.url = url
            self.webhooks = webhooks
        }
    }
}

extension AtlassianJiraContracts4.Webhook.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("webhookIds")
        public var webhookIds: [Int64]

        public init(webhookIds: [Int64]) {
            self.webhookIds = webhookIds
        }
    }
}
