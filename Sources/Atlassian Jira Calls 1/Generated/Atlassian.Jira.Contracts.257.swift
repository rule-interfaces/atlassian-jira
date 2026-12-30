import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.User.Email {
    public struct Bulk: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.User.Email {
    public var bulk: Atlassian.Jira.Path.User.Email.Bulk { .init(contract: contract) }
}

extension Atlassian.Jira.Path.User.Email.Bulk {
    public func get(accountId: [String]) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.UnrestrictedUserEmail {
        try await self.contract.user.email.bulk.get(AtlassianJiraContracts4.User.Email.Bulk.Request.GetQuery(accountId: accountId))
    }
}
