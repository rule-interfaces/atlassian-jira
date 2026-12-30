public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts4.Workflows.Create {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validation: Validation.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AtlassianJiraContracts4.Workflows.Create.Validation.RequestValues.CallAsFunction
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowValidationErrorList
        }
    }
}

extension AtlassianJiraContracts4.Workflows.Create.Validation: HTTP.Interface {}

extension AtlassianJiraContracts4.Workflows.Create.Validation.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/workflows/create/validation"
        HTTP.Body.json(AtlassianJiraContracts4.Workflows.Create.Validation.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts4.Workflows.Create.Validation {
    public enum RequestValues {}
}

extension AtlassianJiraContracts4.Workflows.Create.Validation.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var payload: Atlassian.Jira.WorkflowCreateRequest
        @Named("validationOptions")
        public var validationOptions: Atlassian.Jira.ValidationOptionsForCreate?

        public init(payload: Atlassian.Jira.WorkflowCreateRequest, validationOptions: Atlassian.Jira.ValidationOptionsForCreate? = nil) {
            self.payload = payload
            self.validationOptions = validationOptions
        }
    }
}
