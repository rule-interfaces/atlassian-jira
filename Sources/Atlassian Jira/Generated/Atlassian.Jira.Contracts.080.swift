public import Atlassian_Jira_Calls_1
public import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.FieldStep.ContextStep.Option {
    public struct Move: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let fieldId: String
        package let contextId: Int64
    }
}

extension Atlassian.Jira.Path.FieldStep.ContextStep.Option {
    public var move: Atlassian.Jira.Path.FieldStep.ContextStep.Option.Move { .init(contract: contract, fieldId: fieldId, contextId: contextId) }
}

extension Atlassian.Jira.Path.FieldStep.ContextStep.Option.Move {
    public func callAsFunction(
        customFieldOptionIds: [String],
        after: String? = nil,
        position: AtlassianJiraContracts1.Field.Context.Option.Move.RequestValues.CallAsFunction.Position? = nil
    ) async throws(Atlassian.Jira.Failure) {
        try await self.contract.field.context.option.move(
            fieldId: self.fieldId,
            contextId: self.contextId,
            AtlassianJiraContracts1.Field.Context.Option.Move.RequestValues.CallAsFunction(customFieldOptionIds: customFieldOptionIds, after: after, position: position)
        )
    }
}
