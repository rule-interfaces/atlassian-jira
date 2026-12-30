public import Atlassian_Jira_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension AtlassianJiraContracts3.Project {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ClassificationConfig: ClassificationConfig.Interface, Sendable {
        public protocol Interface {
            func get(projectIdOrKey: String) async throws(Atlassian.Jira.Failure) -> JSON
        }
    }
}

extension AtlassianJiraContracts3.Project.ClassificationConfig: HTTP.Interface {}

extension AtlassianJiraContracts3.Project.ClassificationConfig.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("rest/api/3/project/type/{}")
        "rest/api/3/project"
        \.projectIdOrKey
        "classification-config"
    }
}
