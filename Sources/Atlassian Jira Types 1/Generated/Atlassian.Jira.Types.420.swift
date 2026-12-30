import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeDefaultValueForgeUserFieldPayload: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        public let type: Atlassian.Jira.IssueTypeDefaultValueForgeUserFieldPayload.TypeValue

        public init(accountId: String) {
            self.accountId = accountId
            self.type = .forgeUser
        }

        private init(accountId: String, type: Atlassian.Jira.IssueTypeDefaultValueForgeUserFieldPayload.TypeValue) {
            self.accountId = accountId
            self.type = type
        }
    }
}

extension Atlassian.Jira.IssueTypeDefaultValueForgeUserFieldPayload.TypeValue {
    public var description: String { rawValue }
}

extension Atlassian.Jira.IssueTypeDefaultValueForgeUserFieldPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case forgeUser = "forge.user"
    }
}
