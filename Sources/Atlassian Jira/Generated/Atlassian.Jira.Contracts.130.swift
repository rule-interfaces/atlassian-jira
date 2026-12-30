public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.IssuetypeStep {
    public struct Properties: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueTypeId: String
    }
}

extension Atlassian.Jira.Path.IssuetypeStep {
    public var properties: Atlassian.Jira.Path.IssuetypeStep.Properties { .init(contract: contract, issueTypeId: issueTypeId) }
}

extension Atlassian.Jira.Path.IssuetypeStep.Properties {
    public func list() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PropertyKeys { try await self.contract.issuetype.properties.list(issueTypeId: self.issueTypeId) }
}
