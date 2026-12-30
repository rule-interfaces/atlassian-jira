public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts4.Rest.Internal.Api.Latest.Worklog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func read(_ request: AtlassianJiraContracts4.Rest.Internal.Api.Latest.Worklog.Bulk.Request.Read) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.BulkWorklogKeyResponse
        }
    }
}

extension AtlassianJiraContracts4.Rest.Internal.Api.Latest.Worklog.Bulk: HTTP.Interface {}

extension AtlassianJiraContracts4.Rest.Internal.Api.Latest.Worklog.Bulk.Read: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/internal/api/latest/worklog/bulk"
        HTTP.Body.json(AtlassianJiraContracts4.Rest.Internal.Api.Latest.Worklog.Bulk.Request.Read.self)
    }
}

extension AtlassianJiraContracts4.Rest.Internal.Api.Latest.Worklog.Bulk {
    public enum Request {}
}

extension AtlassianJiraContracts4.Rest.Internal.Api.Latest.Worklog.Bulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Read: Hashable, Sendable, JSON.Coded {
        public var requests: [Atlassian.Jira.WorklogCompositeKey]?

        public init(requests: [Atlassian.Jira.WorklogCompositeKey]? = nil) {
            self.requests = requests
        }
    }
}
