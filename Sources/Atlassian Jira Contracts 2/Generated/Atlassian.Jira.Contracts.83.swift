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

extension AtlassianJiraContracts2.Jql.Function.Computation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: AtlassianJiraContracts2.Jql.Function.Computation.Search.RequestValues.CallAsFunctionQuery,
                _ request: AtlassianJiraContracts2.Jql.Function.Computation.Search.RequestValues.CallAsFunction
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.JqlFunctionPrecomputationGetByIdResponse
        }
    }
}

extension AtlassianJiraContracts2.Jql.Function.Computation.Search: HTTP.Interface {}

extension AtlassianJiraContracts2.Jql.Function.Computation.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/jql/function/computation/search"
        HTTP.Query.form(AtlassianJiraContracts2.Jql.Function.Computation.Search.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(AtlassianJiraContracts2.Jql.Function.Computation.Search.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts2.Jql.Function.Computation.Search {
    public enum RequestValues {}
}

extension AtlassianJiraContracts2.Jql.Function.Computation.Search.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        @Named("orderBy")
        public var orderBy: String?

        public init(orderBy: String? = nil) {
            self.orderBy = orderBy
        }
    }
}

extension AtlassianJiraContracts2.Jql.Function.Computation.Search.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("precomputationIDs")
        public var precomputationIds: [String]?

        public init(precomputationIds: [String]? = nil) {
            self.precomputationIds = precomputationIds
        }
    }
}
