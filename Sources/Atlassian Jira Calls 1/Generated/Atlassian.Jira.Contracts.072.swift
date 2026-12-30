public import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Expression {
    public struct Analyse: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Expression {
    public var analyse: Atlassian.Jira.Path.Expression.Analyse { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Expression.Analyse {
    public func callAsFunction(
        expressions: [String],
        check: AtlassianJiraContracts1.Expression.Analyse.RequestValues.CallAsFunctionQuery.Check? = nil,
        contextVariables: [String: String]? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.JiraExpressionsAnalysis {
        try await self.contract.expression.analyse(
            AtlassianJiraContracts1.Expression.Analyse.RequestValues.CallAsFunctionQuery(check: check),
            AtlassianJiraContracts1.Expression.Analyse.RequestValues.CallAsFunction(expressions: expressions, contextVariables: contextVariables)
        )
    }
}
