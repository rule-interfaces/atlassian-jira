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
    public struct Evaluate: Evaluate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: AtlassianJiraContracts1.Expression.Evaluate.RequestValues.CallAsFunctionQuery,
                _ request: AtlassianJiraContracts1.Expression.Evaluate.RequestValues.CallAsFunction
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.JExpEvaluateJiraExpressionResult
        }
    }
}

extension AtlassianJiraContracts1.Expression.Evaluate: HTTP.Interface {}

extension AtlassianJiraContracts1.Expression.Evaluate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/expression/evaluate"
        HTTP.Query.form(AtlassianJiraContracts1.Expression.Evaluate.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(AtlassianJiraContracts1.Expression.Evaluate.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts1.Expression.Evaluate {
    public enum RequestValues {}
}

extension AtlassianJiraContracts1.Expression.Evaluate.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts1.Expression.Evaluate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var context: Atlassian.Jira.JiraExpressionEvaluateContext?

        public init(expression: String, context: Atlassian.Jira.JiraExpressionEvaluateContext? = nil) {
            self.expression = expression
            self.context = context
        }
    }
}
