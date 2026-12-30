public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import JSON

extension Atlassian.Jira.Path.IssueStep {
    public struct RemotelinkStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueIdOrKey: String
        package let linkId: String
    }
}

extension Atlassian.Jira.Path.IssueStep {
    public func remotelink(_ linkId: String) -> Atlassian.Jira.Path.IssueStep.RemotelinkStep { .init(contract: contract, issueIdOrKey: issueIdOrKey, linkId: linkId) }
}

extension Atlassian.Jira.Path.IssueStep.RemotelinkStep {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.RemoteIssueLink { try await self.contract.issue.remotelink.get(issueIdOrKey: self.issueIdOrKey, linkId: self.linkId) }

    public func update(
        object: Atlassian.Jira.RemoteObject,
        application: Atlassian.Jira.Application? = nil,
        globalId: String? = nil,
        relationship: String? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Atlassian.Jira.Failure) {
        try await self.contract.issue.remotelink.update(
            issueIdOrKey: self.issueIdOrKey,
            linkId: self.linkId,
            AtlassianJiraContracts2.Issue.Remotelink.Request.Update(object: object, application: application, globalId: globalId, relationship: relationship, additional: additional)
        )
    }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.issue.remotelink.delete(issueIdOrKey: self.issueIdOrKey, linkId: self.linkId) }
}
