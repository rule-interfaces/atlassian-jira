import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Expression {
    public struct Evaluate: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Expression {
    public var evaluate: Atlassian.Jira.Path.Expression.Evaluate { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Expression.Evaluate {
    public func callAsFunction(
        expression: String,
        expand: String? = nil,
        context: Atlassian.Jira.JiraExpressionEvaluateContext? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.JExpEvaluateJiraExpressionResult {
        try await self.contract.expression.evaluate(
            AtlassianJiraContracts1.Expression.Evaluate.RequestValues.CallAsFunctionQuery(expand: expand),
            AtlassianJiraContracts1.Expression.Evaluate.RequestValues.CallAsFunction(expression: expression, context: context)
        )
    }
}
