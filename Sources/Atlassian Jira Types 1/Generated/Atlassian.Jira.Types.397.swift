import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeDefaultValueMultiUserPickerPayload: Hashable, Sendable, JSON.Coded {
        @Named("accountIds")
        public var accountIds: [String]
        public let type: Atlassian.Jira.IssueTypeDefaultValueMultiUserPickerPayload.TypeValue

        public init(accountIds: [String]) {
            self.accountIds = accountIds
            self.type = .multiUserSelect
        }

        private init(accountIds: [String], type: Atlassian.Jira.IssueTypeDefaultValueMultiUserPickerPayload.TypeValue) {
            self.accountIds = accountIds
            self.type = type
        }
    }
}

extension Atlassian.Jira.IssueTypeDefaultValueMultiUserPickerPayload.TypeValue {
    public var description: String { rawValue }
}

extension Atlassian.Jira.IssueTypeDefaultValueMultiUserPickerPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case multiUserSelect = "multi.user.select"
    }
}
