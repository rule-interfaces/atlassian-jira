import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.License.ApproximateLicenseCount {
    public struct ProductStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let applicationKey: String
    }
}

extension Atlassian.Jira.Path.License.ApproximateLicenseCount {
    public func product(_ applicationKey: String) -> Atlassian.Jira.Path.License.ApproximateLicenseCount.ProductStep { .init(contract: contract, applicationKey: applicationKey) }
}

extension Atlassian.Jira.Path.License.ApproximateLicenseCount.ProductStep {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.LicenseMetric {
        try await self.contract.license.approximateLicenseCount.productValue.get(applicationKey: self.applicationKey)
    }
}
