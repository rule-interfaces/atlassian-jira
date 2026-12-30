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

extension AtlassianJiraContracts2.Jql {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Parse: Parse.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: AtlassianJiraContracts2.Jql.Parse.RequestValues.CallAsFunctionQuery,
                _ request: AtlassianJiraContracts2.Jql.Parse.RequestValues.CallAsFunction
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ParsedJqlQueries
        }
    }
}

extension AtlassianJiraContracts2.Jql.Parse: HTTP.Interface {}

extension AtlassianJiraContracts2.Jql.Parse.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/jql/parse"
        HTTP.Query.form(AtlassianJiraContracts2.Jql.Parse.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(AtlassianJiraContracts2.Jql.Parse.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts2.Jql.Parse {
    public enum RequestValues {}
}

extension AtlassianJiraContracts2.Jql.Parse.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var validation: AtlassianJiraContracts2.Jql.Parse.RequestValues.CallAsFunctionQuery.Validation

        public init(validation: AtlassianJiraContracts2.Jql.Parse.RequestValues.CallAsFunctionQuery.Validation) {
            self.validation = validation
        }
    }
}

extension AtlassianJiraContracts2.Jql.Parse.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var queries: [String]

        public init(queries: [String]) {
            self.queries = queries
        }
    }
}

extension AtlassianJiraContracts2.Jql.Parse.RequestValues.CallAsFunctionQuery.Validation {
    public var description: String { rawValue }
}

extension AtlassianJiraContracts2.Jql.Parse.RequestValues.CallAsFunctionQuery {
    public enum Validation: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case strict
        case warn
        case none
    }
}
