public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import Coder
public import IETF_RFC_9562

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1.Migration {
    public struct Field: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1.Migration {
    public var field: Atlassian.Jira.Path.Rest.AtlassianConnect.V1.Migration.Field { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1.Migration.Field {
    public func update(atlassianTransferId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, updateValueList: [Atlassian.Jira.ConnectCustomFieldValue]? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.rest.atlassianConnect.v1.migration.field.update(
            AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Field.Request.UpdateHeaders(atlassianTransferId: atlassianTransferId),
            AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Field.Request.Update(updateValueList: updateValueList)
        )
    }
}
