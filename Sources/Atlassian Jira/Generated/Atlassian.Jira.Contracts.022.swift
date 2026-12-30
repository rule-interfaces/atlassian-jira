public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Coder
public import IETF_RFC_9562

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1.Migration.Workflow.Rule {
    public struct Search: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1.Migration.Workflow.Rule {
    public var search: Atlassian.Jira.Path.Rest.AtlassianConnect.V1.Migration.Workflow.Rule.Search { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1.Migration.Workflow.Rule.Search {
    public func callAsFunction(
        ruleIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
        workflowEntityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        atlassianTransferId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        expand: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowRulesSearchDetails {
        try await self.contract.rest.atlassianConnect.v1.migration.workflow.rule.search(
            AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Workflow.Rule.Search.RequestValues.CallAsFunctionHeaders(atlassianTransferId: atlassianTransferId),
            AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Workflow.Rule.Search.RequestValues.CallAsFunction(ruleIds: ruleIds, workflowEntityId: workflowEntityId, expand: expand)
        )
    }
}
