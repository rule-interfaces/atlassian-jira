public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraExpressionEvaluateContext: Hashable, Sendable, JSON.Coded {
        public var board: Int64?
        public var custom: [String: Atlassian.Jira.JiraExpressionEvaluateContext.Custom]?
        @Named("customerRequest")
        public var customerRequest: Int64?
        public var issue: Atlassian.Jira.IdOrKey?
        public var issues: Atlassian.Jira.JexpEvaluateCtxIssues?
        public var project: Atlassian.Jira.IdOrKey?
        @Named("serviceDesk")
        public var serviceDesk: Int64?
        public var sprint: Int64?

        public init(
            board: Int64? = nil,
            custom: [String: Atlassian.Jira.JiraExpressionEvaluateContext.Custom]? = nil,
            customerRequest: Int64? = nil,
            issue: Atlassian.Jira.IdOrKey? = nil,
            issues: Atlassian.Jira.JexpEvaluateCtxIssues? = nil,
            project: Atlassian.Jira.IdOrKey? = nil,
            serviceDesk: Int64? = nil,
            sprint: Int64? = nil
        ) {
            self.board = board
            self.custom = custom
            self.customerRequest = customerRequest
            self.issue = issue
            self.issues = issues
            self.project = project
            self.serviceDesk = serviceDesk
            self.sprint = sprint
        }
    }
}

extension Atlassian.Jira.JiraExpressionEvaluateContext.Custom {
    public static var coder: Atlassian.Jira.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .customContextVariable(try Atlassian.Jira.CustomContextVariable.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Atlassian.Jira.CustomContextVariable.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .customContextVariable(let value): try Atlassian.Jira.CustomContextVariable.coder.json(value)
                case .list(let value): try JSON.Array(Atlassian.Jira.CustomContextVariable.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Atlassian.Jira.JiraExpressionEvaluateContext {
    public enum Custom: Hashable, Sendable, JSON.Coded {
        indirect case customContextVariable(Atlassian.Jira.CustomContextVariable)
        indirect case list([Atlassian.Jira.CustomContextVariable])
        case other(JSON)
    }
}
