public import Atlassian_Jira_Types
import Coder_Macros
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
    public struct Analyse: Analyse.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: AtlassianJiraContracts1.Expression.Analyse.RequestValues.CallAsFunctionQuery,
                _ request: AtlassianJiraContracts1.Expression.Analyse.RequestValues.CallAsFunction
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.JiraExpressionsAnalysis
        }
    }
}

extension AtlassianJiraContracts1.Expression.Analyse: HTTP.Interface {}

extension AtlassianJiraContracts1.Expression.Analyse.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/expression/analyse"
        HTTP.Query.form(AtlassianJiraContracts1.Expression.Analyse.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(AtlassianJiraContracts1.Expression.Analyse.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts1.Expression.Analyse {
    public enum RequestValues {}
}

extension AtlassianJiraContracts1.Expression.Analyse.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var check: AtlassianJiraContracts1.Expression.Analyse.RequestValues.CallAsFunctionQuery.Check?

        public init(check: AtlassianJiraContracts1.Expression.Analyse.RequestValues.CallAsFunctionQuery.Check? = nil) {
            self.check = check
        }
    }
}

extension AtlassianJiraContracts1.Expression.Analyse.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var expressions: [String]
        @Named("contextVariables")
        public var contextVariables: [String: String]?

        public init(expressions: [String], contextVariables: [String: String]? = nil) {
            self.expressions = expressions
            self.contextVariables = contextVariables
        }
    }
}

extension AtlassianJiraContracts1.Expression.Analyse.RequestValues.CallAsFunctionQuery.Check {
    public var description: String { rawValue }
}

extension AtlassianJiraContracts1.Expression.Analyse.RequestValues.CallAsFunctionQuery {
    public enum Check: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case syntax
        case type
        case complexity
    }
}
