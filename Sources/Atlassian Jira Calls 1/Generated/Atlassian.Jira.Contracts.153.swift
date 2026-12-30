import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.License {
    public struct ApproximateLicenseCount: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.License {
    public var approximateLicenseCount: Atlassian.Jira.Path.License.ApproximateLicenseCount { .init(contract: contract) }
}

extension Atlassian.Jira.Path.License.ApproximateLicenseCount {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.LicenseMetric { try await self.contract.license.approximateLicenseCount.get() }
}
