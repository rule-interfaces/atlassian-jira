public import Atlassian_Jira_Types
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
    public struct Uniform: Uniform.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AtlassianJiraContracts1.Agents.Bulk.Invoke.Uniform.RequestValues.CallAsFunction
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.BulkAgentSessionsResponse
        }
    }
}

extension AtlassianJiraContracts1.Agents.Bulk.Invoke.Uniform: HTTP.Interface {}

extension AtlassianJiraContracts1.Agents.Bulk.Invoke.Uniform.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/agents/bulk/invoke/uniform"
        HTTP.Body.json(AtlassianJiraContracts1.Agents.Bulk.Invoke.Uniform.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts1.Agents.Bulk.Invoke.Uniform {
    public enum RequestValues {}
}

extension AtlassianJiraContracts1.Agents.Bulk.Invoke.Uniform.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("agentId")
        public var agentId: String
        @Named("clientMutationId")
        public var clientMutationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("issueIds")
        public var issueIds: [String]
        @Named("userPrompt")
        public var userPrompt: String?

        public init(agentId: String, clientMutationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, issueIds: [String], userPrompt: String? = nil) {
            self.agentId = agentId
            self.clientMutationId = clientMutationId
            self.issueIds = issueIds
            self.userPrompt = userPrompt
        }
    }
}
