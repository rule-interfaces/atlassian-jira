public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct PoliciesStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let policyId: String
    }
}

extension Atlassian.Jira.Path {
    public func policies(_ policyId: String) -> Atlassian.Jira.Path.PoliciesStep { .init(contract: contract, policyId: policyId) }
}

extension Atlassian.Jira.Path.PoliciesStep {
    public func apply(projectIds: [Int64]? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.BulkPolicyOperationResponse {
        try await self.contract.policies.apply(policyId: self.policyId, AtlassianJiraContracts3.Policies.Request.Apply(projectIds: projectIds))
    }

    public func remove(projectIds: [Int64]? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.BulkPolicyOperationResponse {
        try await self.contract.policies.remove(policyId: self.policyId, AtlassianJiraContracts3.Policies.Request.Remove(projectIds: projectIds))
    }
}
