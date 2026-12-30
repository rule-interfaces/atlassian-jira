public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct IssuesecurityschemesStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let schemeId: String
    }
}

extension Atlassian.Jira.Path {
    public func issuesecurityschemes(_ schemeId: String) -> Atlassian.Jira.Path.IssuesecurityschemesStep { .init(contract: contract, schemeId: schemeId) }
}

extension Atlassian.Jira.Path.IssuesecurityschemesStep {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SecurityScheme { try await self.contract.issuesecurityschemes.get(schemeId: self.schemeId) }

    public func update(description: String? = nil, name: String? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.issuesecurityschemes.update(schemeId: self.schemeId, AtlassianJiraContracts2.Issuesecurityschemes.Request.Update(description: description, name: name))
    }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.issuesecurityschemes.delete(schemeId: self.schemeId) }
}
