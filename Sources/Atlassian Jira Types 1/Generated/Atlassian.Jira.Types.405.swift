public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeDefaultValueLabelsPayload: Hashable, Sendable, JSON.Coded {
        public var labels: [String]
        public let type: Atlassian.Jira.IssueTypeDefaultValueLabelsPayload.TypeValue

        public init(labels: [String]) {
            self.labels = labels
            self.type = .labels
        }

        private init(labels: [String], type: Atlassian.Jira.IssueTypeDefaultValueLabelsPayload.TypeValue) {
            self.labels = labels
            self.type = type
        }
    }
}

extension Atlassian.Jira.IssueTypeDefaultValueLabelsPayload.TypeValue {
    public var description: String { rawValue }
}

extension Atlassian.Jira.IssueTypeDefaultValueLabelsPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case labels
    }
}
