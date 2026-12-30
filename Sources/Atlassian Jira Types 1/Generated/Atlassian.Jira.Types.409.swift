public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeDefaultValueReadOnlyPayload: Hashable, Sendable, JSON.Coded {
        public let type: Atlassian.Jira.IssueTypeDefaultValueReadOnlyPayload.TypeValue
        public var text: String?

        public init(text: String? = nil) {
            self.text = text
            self.type = .readonly
        }

        private init(type: Atlassian.Jira.IssueTypeDefaultValueReadOnlyPayload.TypeValue, text: String?) {
            self.type = type
            self.text = text
        }
    }
}

extension Atlassian.Jira.IssueTypeDefaultValueReadOnlyPayload.TypeValue {
    public var description: String { rawValue }
}

extension Atlassian.Jira.IssueTypeDefaultValueReadOnlyPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case readonly
    }
}
