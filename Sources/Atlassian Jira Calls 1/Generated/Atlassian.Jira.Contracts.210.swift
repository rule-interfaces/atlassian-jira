import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Redact {
    public struct StatusStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let jobId: String
    }
}

extension Atlassian.Jira.Path.Redact {
    public func status(_ jobId: String) -> Atlassian.Jira.Path.Redact.StatusStep { .init(contract: contract, jobId: jobId) }
}

extension Atlassian.Jira.Path.Redact.StatusStep {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.RedactionJobStatusResponse { try await self.contract.redact.status.get(jobId: self.jobId) }
}
