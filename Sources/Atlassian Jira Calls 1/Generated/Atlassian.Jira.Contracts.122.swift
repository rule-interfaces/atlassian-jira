import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path {
    public struct IssueLink: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var issueLink: Atlassian.Jira.Path.IssueLink { .init(contract: contract) }
}

extension Atlassian.Jira.Path.IssueLink {
    public func create(
        inwardIssue: Atlassian.Jira.LinkedIssue,
        outwardIssue: Atlassian.Jira.LinkedIssue,
        type: Atlassian.Jira.IssueLinkType,
        comment: Atlassian.Jira.Comment? = nil
    ) async throws(Atlassian.Jira.Failure) {
        try await self.contract.issueLink.create(AtlassianJiraContracts2.IssueLink.Request.Create(inwardIssue: inwardIssue, outwardIssue: outwardIssue, type: type, comment: comment))
    }
}
