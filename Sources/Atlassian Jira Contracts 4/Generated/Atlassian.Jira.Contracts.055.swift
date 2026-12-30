public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts4.Webhook {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Refresh: Refresh.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AtlassianJiraContracts4.Webhook.Refresh.RequestValues.CallAsFunction) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WebhooksExpirationDate
        }
    }
}

extension AtlassianJiraContracts4.Webhook.Refresh: HTTP.Interface {}

extension AtlassianJiraContracts4.Webhook.Refresh.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/webhook/refresh"
        HTTP.Body.json(AtlassianJiraContracts4.Webhook.Refresh.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts4.Webhook.Refresh {
    public enum RequestValues {}
}

extension AtlassianJiraContracts4.Webhook.Refresh.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("webhookIds")
        public var webhookIds: [Int64]

        public init(webhookIds: [Int64]) {
            self.webhookIds = webhookIds
        }
    }
}
