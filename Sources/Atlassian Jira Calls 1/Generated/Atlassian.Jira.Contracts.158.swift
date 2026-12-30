import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Mypreferences {
    public struct Locale: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Mypreferences {
    public var locale: Atlassian.Jira.Path.Mypreferences.Locale { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Mypreferences.Locale {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Locale { try await self.contract.mypreferences.locale.get() }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func set(locale: String? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.mypreferences.locale.set(AtlassianJiraContracts3.Mypreferences.Locale.Request.Set(locale: locale))
    }
}
