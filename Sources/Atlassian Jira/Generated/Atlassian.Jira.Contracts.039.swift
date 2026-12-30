public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Rest.Internal.Api.Latest.Worklog {
    public struct Bulk: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Rest.Internal.Api.Latest.Worklog {
    public var bulk: Atlassian.Jira.Path.Rest.Internal.Api.Latest.Worklog.Bulk { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Rest.Internal.Api.Latest.Worklog.Bulk {
    public func read(requests: [Atlassian.Jira.WorklogCompositeKey]? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.BulkWorklogKeyResponse {
        try await self.contract.rest.`internal`.api.latest.worklog.bulk.read(AtlassianJiraContracts4.Rest.Internal.Api.Latest.Worklog.Bulk.Request.Read(requests: requests))
    }
}
