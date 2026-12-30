public import Atlassian_Jira_Calls_1
public import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import Coder
public import IETF_RFC_3986

extension Atlassian.Jira.Path.IssueStep {
    public struct Assignee: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueIdOrKey: String
    }
}

extension Atlassian.Jira.Path.IssueStep {
    public var assignee: Atlassian.Jira.Path.IssueStep.Assignee { .init(contract: contract, issueIdOrKey: issueIdOrKey) }
}

extension Atlassian.Jira.Path.IssueStep.Assignee {
    public func set(
        notifyUsers: Bool? = nil,
        accountId: String? = nil,
        accountType: AtlassianJiraContracts2.Issue.Assignee.Request.Set.AccountType? = nil,
        active: Bool? = nil,
        appType: String? = nil,
        applicationRoles: Atlassian.Jira.SimpleListWrapperApplicationRole? = nil,
        avatarUrls: Atlassian.Jira.AvatarUrls? = nil,
        displayName: String? = nil,
        emailAddress: String? = nil,
        expand: String? = nil,
        groups: Atlassian.Jira.SimpleListWrapperGroupName? = nil,
        guest: Bool? = nil,
        key: String? = nil,
        locale: String? = nil,
        name: String? = nil,
        self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        timeZone: String? = nil
    ) async throws(Atlassian.Jira.Failure) {
        try await self.contract.issue.assignee.set(
            issueIdOrKey: self.issueIdOrKey,
            AtlassianJiraContracts2.Issue.Assignee.Request.SetQuery(notifyUsers: notifyUsers),
            AtlassianJiraContracts2.Issue.Assignee.Request.Set(
                accountId: accountId,
                accountType: accountType,
                active: active,
                appType: appType,
                applicationRoles: applicationRoles,
                avatarUrls: avatarUrls,
                displayName: displayName,
                emailAddress: emailAddress,
                expand: expand,
                groups: groups,
                guest: guest,
                key: key,
                locale: locale,
                name: name,
                self: _self,
                timeZone: timeZone
            )
        )
    }
}
