public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension AtlassianJiraContracts1.ApplicationProperties {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AdvancedSettings: AdvancedSettings.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ApplicationProperty]
        }
    }
}

extension AtlassianJiraContracts1.ApplicationProperties.AdvancedSettings: HTTP.Interface {}

extension AtlassianJiraContracts1.ApplicationProperties.AdvancedSettings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/application-properties/advanced-settings"
    }
}
