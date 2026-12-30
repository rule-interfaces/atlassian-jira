public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeDefaultValueTextAreaPayload: Hashable, Sendable, JSON.Coded {
        public let type: Atlassian.Jira.IssueTypeDefaultValueTextAreaPayload.TypeValue
        public var text: String?

        public init(text: String? = nil) {
            self.text = text
            self.type = .textarea
        }

        private init(type: Atlassian.Jira.IssueTypeDefaultValueTextAreaPayload.TypeValue, text: String?) {
            self.type = type
            self.text = text
        }
    }
}

extension Atlassian.Jira.IssueTypeDefaultValueTextAreaPayload.TypeValue {
    public var description: String { rawValue }
}

extension Atlassian.Jira.IssueTypeDefaultValueTextAreaPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case textarea
    }
}
