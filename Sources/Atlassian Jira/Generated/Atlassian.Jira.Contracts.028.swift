public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1 {
    public struct Fields: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let connectKey: String
        package let jiraIssueFieldsKey: String
    }
}

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1 {
    public func fields(_ connectKey: String, _ jiraIssueFieldsKey: String) -> Atlassian.Jira.Path.Rest.AtlassianConnect.V1.Fields {
        .init(contract: contract, connectKey: connectKey, jiraIssueFieldsKey: jiraIssueFieldsKey)
    }
}
