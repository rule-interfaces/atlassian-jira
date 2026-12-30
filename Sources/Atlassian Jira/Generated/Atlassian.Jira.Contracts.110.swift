public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import JSON

extension Atlassian.Jira.Path.IssueStep {
    public struct Transitions: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueIdOrKey: String
    }
}

extension Atlassian.Jira.Path.IssueStep {
    public var transitions: Atlassian.Jira.Path.IssueStep.Transitions { .init(contract: contract, issueIdOrKey: issueIdOrKey) }
}

extension Atlassian.Jira.Path.IssueStep.Transitions {
    public func list(
        expand: String? = nil,
        transitionId: String? = nil,
        skipRemoteOnlyCondition: Bool? = nil,
        includeUnavailableTransitions: Bool? = nil,
        sortByOpsBarAndStatus: Bool? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Transitions {
        try await self.contract.issue.transitions.list(
            issueIdOrKey: self.issueIdOrKey,
            AtlassianJiraContracts2.Issue.Transitions.Request.ListQuery(
                expand: expand,
                transitionId: transitionId,
                skipRemoteOnlyCondition: skipRemoteOnlyCondition,
                includeUnavailableTransitions: includeUnavailableTransitions,
                sortByOpsBarAndStatus: sortByOpsBarAndStatus
            )
        )
    }

    public func perform(
        preferFieldAssociatedErrors: Bool? = nil,
        notifyUsers: Bool? = nil,
        fields: JSON? = nil,
        historyMetadata: Atlassian.Jira.HistoryMetadata? = nil,
        properties: [Atlassian.Jira.EntityProperty]? = nil,
        transition: Atlassian.Jira.IssueTransition? = nil,
        update: [String: [Atlassian.Jira.FieldUpdateOperation]]? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Atlassian.Jira.Failure) {
        try await self.contract.issue.transitions.perform(
            issueIdOrKey: self.issueIdOrKey,
            AtlassianJiraContracts2.Issue.Transitions.Request.PerformQuery(preferFieldAssociatedErrors: preferFieldAssociatedErrors, notifyUsers: notifyUsers),
            AtlassianJiraContracts2.Issue.Transitions.Request.Perform(
                fields: fields,
                historyMetadata: historyMetadata,
                properties: properties,
                transition: transition,
                update: update,
                additional: additional
            )
        )
    }
}
