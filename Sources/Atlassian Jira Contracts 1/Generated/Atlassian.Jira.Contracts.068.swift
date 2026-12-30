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

extension AtlassianJiraContracts1.Expression {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Eval: Eval.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: AtlassianJiraContracts1.Expression.Eval.RequestValues.CallAsFunctionQuery,
                _ request: AtlassianJiraContracts1.Expression.Eval.RequestValues.CallAsFunction
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.JiraExpressionResult
        }
    }
}

extension AtlassianJiraContracts1.Expression.Eval: HTTP.Interface {}

extension AtlassianJiraContracts1.Expression.Eval.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/expression/eval"
        HTTP.Query.form(AtlassianJiraContracts1.Expression.Eval.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(AtlassianJiraContracts1.Expression.Eval.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts1.Expression.Eval {
    public enum RequestValues {}
}

extension AtlassianJiraContracts1.Expression.Eval.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts1.Expression.Eval.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var context: Atlassian.Jira.JiraExpressionEvalContext?

        public init(expression: String, context: Atlassian.Jira.JiraExpressionEvalContext? = nil) {
            self.expression = expression
            self.context = context
        }
    }
}
