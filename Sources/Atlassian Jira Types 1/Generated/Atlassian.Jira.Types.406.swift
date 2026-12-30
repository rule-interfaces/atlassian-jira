public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeDefaultValueTextFieldPayload: Hashable, Sendable, JSON.Coded {
        public let type: Atlassian.Jira.IssueTypeDefaultValueTextFieldPayload.TypeValue
        public var text: String?

        public init(text: String? = nil) {
            self.text = text
            self.type = .textfield
        }

        private init(type: Atlassian.Jira.IssueTypeDefaultValueTextFieldPayload.TypeValue, text: String?) {
            self.type = type
            self.text = text
        }
    }
}

extension Atlassian.Jira.IssueTypeDefaultValueTextFieldPayload.TypeValue {
    public var description: String { rawValue }
}

extension Atlassian.Jira.IssueTypeDefaultValueTextFieldPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case textfield
    }
}
