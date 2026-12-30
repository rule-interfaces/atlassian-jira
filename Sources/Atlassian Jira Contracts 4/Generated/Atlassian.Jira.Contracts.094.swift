public import Atlassian_Jira_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts4.Worklog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: AtlassianJiraContracts4.Worklog.List.RequestValues.CallAsFunctionQuery,
                _ request: AtlassianJiraContracts4.Worklog.List.RequestValues.CallAsFunction
            ) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.Worklog]
        }
    }
}

extension AtlassianJiraContracts4.Worklog.List: HTTP.Interface {}

extension AtlassianJiraContracts4.Worklog.List.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/worklog/list"
        HTTP.Query.form(AtlassianJiraContracts4.Worklog.List.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(AtlassianJiraContracts4.Worklog.List.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts4.Worklog.List {
    public enum RequestValues {}
}

extension AtlassianJiraContracts4.Worklog.List.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts4.Worklog.List.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var ids: [Int64]

        public init(ids: [Int64]) {
            self.ids = ids
        }
    }
}
