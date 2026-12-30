public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import JSON

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1.App.Module {
    public struct Dynamic: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1.App.Module {
    public var dynamic: Atlassian.Jira.Path.Rest.AtlassianConnect.V1.App.Module.Dynamic { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1.App.Module.Dynamic {
    public func list() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ConnectModules { try await self.contract.rest.atlassianConnect.v1.app.module.dynamic.list() }

    public func create(modules: [JSON]) async throws(Atlassian.Jira.Failure) {
        try await self.contract.rest.atlassianConnect.v1.app.module.dynamic.create(AtlassianJiraContracts4.Rest.AtlassianConnect.V1.App.Module.Dynamic.Request.Create(modules: modules))
    }

    public func delete(moduleKey: [String]? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.rest.atlassianConnect.v1.app.module.dynamic.delete(AtlassianJiraContracts4.Rest.AtlassianConnect.V1.App.Module.Dynamic.Request.DeleteQuery(moduleKey: moduleKey))
    }
}
