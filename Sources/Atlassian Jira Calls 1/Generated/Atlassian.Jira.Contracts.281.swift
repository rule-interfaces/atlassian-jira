import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Workflow {
    public struct Search: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Workflow {
    public var search: Atlassian.Jira.Path.Workflow.Search { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Workflow.Search {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func callAsFunction(
        startAt: Int64? = nil,
        maxResults: Int32? = nil,
        workflowName: [String]? = nil,
        expand: String? = nil,
        queryString: String? = nil,
        orderBy: String? = nil,
        isActive: Bool? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowPage {
        try await self.contract.workflow.search(
            AtlassianJiraContracts4.Workflow.Search.RequestValues.CallAsFunctionQuery(
                startAt: startAt,
                maxResults: maxResults,
                workflowName: workflowName,
                expand: expand,
                queryString: queryString,
                orderBy: orderBy,
                isActive: isActive
            )
        )
    }
}
