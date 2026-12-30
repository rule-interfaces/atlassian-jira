public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension AtlassianJiraContracts1.Agents.Bulk.Invoke {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AtlassianJiraContracts1.Agents.Bulk.Invoke.Batch.RequestValues.CallAsFunction
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.BulkAgentSessionsResponse
        }
    }
}

extension AtlassianJiraContracts1.Agents.Bulk.Invoke.Batch: HTTP.Interface {}

extension AtlassianJiraContracts1.Agents.Bulk.Invoke.Batch.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/agents/bulk/invoke/batch"
        HTTP.Body.json(AtlassianJiraContracts1.Agents.Bulk.Invoke.Batch.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts1.Agents.Bulk.Invoke.Batch {
    public enum RequestValues {}
}

extension AtlassianJiraContracts1.Agents.Bulk.Invoke.Batch.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("clientMutationId")
        public var clientMutationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var invocations: [Atlassian.Jira.BulkAgentSessionInvocation]

        public init(clientMutationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, invocations: [Atlassian.Jira.BulkAgentSessionInvocation]) {
            self.clientMutationId = clientMutationId
            self.invocations = invocations
        }
    }
}
