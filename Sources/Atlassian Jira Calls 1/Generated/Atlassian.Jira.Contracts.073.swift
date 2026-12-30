import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Expression {
    public struct Eval: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Expression {
    public var eval: Atlassian.Jira.Path.Expression.Eval { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Expression.Eval {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func callAsFunction(
        expression: String,
        expand: String? = nil,
        context: Atlassian.Jira.JiraExpressionEvalContext? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.JiraExpressionResult {
        try await self.contract.expression.eval(
            AtlassianJiraContracts1.Expression.Eval.RequestValues.CallAsFunctionQuery(expand: expand),
            AtlassianJiraContracts1.Expression.Eval.RequestValues.CallAsFunction(expression: expression, context: context)
        )
    }
}
