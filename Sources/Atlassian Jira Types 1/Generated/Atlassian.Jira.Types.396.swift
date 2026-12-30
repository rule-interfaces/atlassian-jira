import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeDefaultValueSingleUserPickerPayload: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        public let type: Atlassian.Jira.IssueTypeDefaultValueSingleUserPickerPayload.TypeValue

        public init(accountId: String) {
            self.accountId = accountId
            self.type = .singleUserSelect
        }

        private init(accountId: String, type: Atlassian.Jira.IssueTypeDefaultValueSingleUserPickerPayload.TypeValue) {
            self.accountId = accountId
            self.type = type
        }
    }
}

extension Atlassian.Jira.IssueTypeDefaultValueSingleUserPickerPayload.TypeValue {
    public var description: String { rawValue }
}

extension Atlassian.Jira.IssueTypeDefaultValueSingleUserPickerPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case singleUserSelect = "single.user.select"
    }
}
