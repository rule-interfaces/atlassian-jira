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

extension AtlassianJiraContracts1.Comment {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: AtlassianJiraContracts1.Comment.List.RequestValues.CallAsFunctionQuery,
                _ request: AtlassianJiraContracts1.Comment.List.RequestValues.CallAsFunction
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.CommentPage
        }
    }
}

extension AtlassianJiraContracts1.Comment.List: HTTP.Interface {}

extension AtlassianJiraContracts1.Comment.List.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/comment/list"
        HTTP.Query.form(AtlassianJiraContracts1.Comment.List.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(AtlassianJiraContracts1.Comment.List.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts1.Comment.List {
    public enum RequestValues {}
}

extension AtlassianJiraContracts1.Comment.List.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts1.Comment.List.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var ids: [Int64]

        public init(ids: [Int64]) {
            self.ids = ids
        }
    }
}
