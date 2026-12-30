import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeDefaultValueForgeMultiUserFieldPayload: Hashable, Sendable, JSON.Coded {
        @Named("accountIds")
        public var accountIds: [String]
        public let type: Atlassian.Jira.IssueTypeDefaultValueForgeMultiUserFieldPayload.TypeValue

        public init(accountIds: [String]) {
            self.accountIds = accountIds
            self.type = .forgeUserList
        }

        private init(accountIds: [String], type: Atlassian.Jira.IssueTypeDefaultValueForgeMultiUserFieldPayload.TypeValue) {
            self.accountIds = accountIds
            self.type = type
        }
    }
}

extension Atlassian.Jira.IssueTypeDefaultValueForgeMultiUserFieldPayload.TypeValue {
    public var description: String { rawValue }
}

extension Atlassian.Jira.IssueTypeDefaultValueForgeMultiUserFieldPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case forgeUserList = "forge.user.list"
    }
}
