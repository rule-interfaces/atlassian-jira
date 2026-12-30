import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeDefaultValueForgeGroupFieldPayload: Hashable, Sendable, JSON.Coded {
        @Named("groupId")
        public var groupId: String
        public let type: Atlassian.Jira.IssueTypeDefaultValueForgeGroupFieldPayload.TypeValue

        public init(groupId: String) {
            self.groupId = groupId
            self.type = .forgeGroup
        }

        private init(groupId: String, type: Atlassian.Jira.IssueTypeDefaultValueForgeGroupFieldPayload.TypeValue) {
            self.groupId = groupId
            self.type = type
        }
    }
}

extension Atlassian.Jira.IssueTypeDefaultValueForgeGroupFieldPayload.TypeValue {
    public var description: String { rawValue }
}

extension Atlassian.Jira.IssueTypeDefaultValueForgeGroupFieldPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case forgeGroup = "forge.group"
    }
}
