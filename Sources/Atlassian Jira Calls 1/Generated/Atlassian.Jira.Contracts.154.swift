public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.License.ApproximateLicenseCount {
    public struct Product: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.License.ApproximateLicenseCount {
    public var product: Atlassian.Jira.Path.License.ApproximateLicenseCount.Product { .init(contract: contract) }
}
