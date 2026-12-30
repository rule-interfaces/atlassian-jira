public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeDefaultValueForgeMultiStringFieldPayload: Hashable, Sendable, JSON.Coded {
        public let type: Atlassian.Jira.IssueTypeDefaultValueForgeMultiStringFieldPayload.TypeValue
        public var values: [String]?

        public init(values: [String]? = nil) {
            self.values = values
            self.type = .forgeStringList
        }

        private init(type: Atlassian.Jira.IssueTypeDefaultValueForgeMultiStringFieldPayload.TypeValue, values: [String]?) {
            self.type = type
            self.values = values
        }
    }
}

extension Atlassian.Jira.IssueTypeDefaultValueForgeMultiStringFieldPayload.TypeValue {
    public var description: String { rawValue }
}

extension Atlassian.Jira.IssueTypeDefaultValueForgeMultiStringFieldPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case forgeStringList = "forge.string.list"
    }
}
