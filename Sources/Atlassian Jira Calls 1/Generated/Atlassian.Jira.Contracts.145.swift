import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Reply

extension Atlassian.Jira.Path.Jql.Function {
    public struct Computation: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Jql.Function {
    public var computation: Atlassian.Jira.Path.Jql.Function.Computation { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Jql.Function.Computation {
    public func list(
        functionKey: [String]? = nil,
        startAt: Int64? = nil,
        maxResults: Int32? = nil,
        orderBy: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.JqlFunctionPrecomputationPage {
        try await self.contract.jql.function.computation.list(
            AtlassianJiraContracts2.Jql.Function.Computation.Request.ListQuery(functionKey: functionKey, startAt: startAt, maxResults: maxResults, orderBy: orderBy)
        )
    }

    public func update(
        skipNotFoundPrecomputations: Bool? = nil,
        values: [Atlassian.Jira.JqlFunctionPrecomputationUpdate]? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.JqlFunctionPrecomputationUpdateResponse? {
        try await self.contract.jql.function.computation.update(
            AtlassianJiraContracts2.Jql.Function.Computation.Request.UpdateQuery(skipNotFoundPrecomputations: skipNotFoundPrecomputations),
            AtlassianJiraContracts2.Jql.Function.Computation.Request.Update(values: values)
        ).body
    }

    public func updateReply(
        skipNotFoundPrecomputations: Bool? = nil,
        values: [Atlassian.Jira.JqlFunctionPrecomputationUpdate]? = nil
    ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.JqlFunctionPrecomputationUpdateResponse?> {
        try await self.contract.jql.function.computation.update(
            AtlassianJiraContracts2.Jql.Function.Computation.Request.UpdateQuery(skipNotFoundPrecomputations: skipNotFoundPrecomputations),
            AtlassianJiraContracts2.Jql.Function.Computation.Request.Update(values: values)
        )
    }
}
