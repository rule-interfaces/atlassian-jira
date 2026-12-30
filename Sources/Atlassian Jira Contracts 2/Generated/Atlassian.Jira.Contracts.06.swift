public import Atlassian_Jira_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts2.Filter {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Owner: Owner.Interface, Sendable {
        public protocol Interface {
            func update(id: Int64, _ request: AtlassianJiraContracts2.Filter.Owner.Request.Update) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts2.Filter.Owner: HTTP.Interface {}

extension AtlassianJiraContracts2.Filter.Owner.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/filter"
        \.id
        "owner"
        HTTP.Body.json(AtlassianJiraContracts2.Filter.Owner.Request.Update.self)
    }
}

extension AtlassianJiraContracts2.Filter.Owner {
    public enum Request {}
}

extension AtlassianJiraContracts2.Filter.Owner.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String

        public init(accountId: String) {
            self.accountId = accountId
        }
    }
}
