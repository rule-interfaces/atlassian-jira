public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeDefaultValueLongTextPayload: Hashable, Sendable, JSON.Coded {
        public let type: Atlassian.Jira.IssueTypeDefaultValueLongTextPayload.TypeValue
        public var text: String?

        public init(text: String? = nil) {
            self.text = text
            self.type = .longtext
        }

        private init(type: Atlassian.Jira.IssueTypeDefaultValueLongTextPayload.TypeValue, text: String?) {
            self.type = type
            self.text = text
        }
    }
}

extension Atlassian.Jira.IssueTypeDefaultValueLongTextPayload.TypeValue {
    public var description: String { rawValue }
}

extension Atlassian.Jira.IssueTypeDefaultValueLongTextPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case longtext
    }
}
