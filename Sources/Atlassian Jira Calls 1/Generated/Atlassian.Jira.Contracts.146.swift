import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Jql.Function.Computation {
    public struct Search: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Jql.Function.Computation {
    public var search: Atlassian.Jira.Path.Jql.Function.Computation.Search { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Jql.Function.Computation.Search {
    public func callAsFunction(orderBy: String? = nil, precomputationIds: [String]? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.JqlFunctionPrecomputationGetByIdResponse {
        try await self.contract.jql.function.computation.search(
            AtlassianJiraContracts2.Jql.Function.Computation.Search.RequestValues.CallAsFunctionQuery(orderBy: orderBy),
            AtlassianJiraContracts2.Jql.Function.Computation.Search.RequestValues.CallAsFunction(precomputationIds: precomputationIds)
        )
    }
}
