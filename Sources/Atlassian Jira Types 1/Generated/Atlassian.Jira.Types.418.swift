import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeDefaultValueForgeMultiGroupFieldPayload: Hashable, Sendable, JSON.Coded {
        @Named("groupIds")
        public var groupIds: [String]
        public let type: Atlassian.Jira.IssueTypeDefaultValueForgeMultiGroupFieldPayload.TypeValue

        public init(groupIds: [String]) {
            self.groupIds = groupIds
            self.type = .forgeGroupList
        }

        private init(groupIds: [String], type: Atlassian.Jira.IssueTypeDefaultValueForgeMultiGroupFieldPayload.TypeValue) {
            self.groupIds = groupIds
            self.type = type
        }
    }
}

extension Atlassian.Jira.IssueTypeDefaultValueForgeMultiGroupFieldPayload.TypeValue {
    public var description: String { rawValue }
}

extension Atlassian.Jira.IssueTypeDefaultValueForgeMultiGroupFieldPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case forgeGroupList = "forge.group.list"
    }
}
