import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.User {
    public struct Email: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.User {
    public var email: Atlassian.Jira.Path.User.Email { .init(contract: contract) }
}

extension Atlassian.Jira.Path.User.Email {
    public func get(accountId: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.UnrestrictedUserEmail {
        try await self.contract.user.email.get(AtlassianJiraContracts4.User.Email.Request.GetQuery(accountId: accountId))
    }
}
