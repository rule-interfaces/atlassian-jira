public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeDefaultValueUrlPayload: Hashable, Sendable, JSON.Coded {
        public let type: Atlassian.Jira.IssueTypeDefaultValueUrlPayload.TypeValue
        public var url: String

        public init(url: String) {
            self.url = url
            self.type = .url
        }

        private init(type: Atlassian.Jira.IssueTypeDefaultValueUrlPayload.TypeValue, url: String) {
            self.type = type
            self.url = url
        }
    }
}

extension Atlassian.Jira.IssueTypeDefaultValueUrlPayload.TypeValue {
    public var description: String { rawValue }
}

extension Atlassian.Jira.IssueTypeDefaultValueUrlPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case url
    }
}
