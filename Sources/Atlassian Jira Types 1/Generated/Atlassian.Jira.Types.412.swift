public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeDefaultValueForgeStringFieldPayload: Hashable, Sendable, JSON.Coded {
        public let type: Atlassian.Jira.IssueTypeDefaultValueForgeStringFieldPayload.TypeValue
        public var text: String?

        public init(text: String? = nil) {
            self.text = text
            self.type = .forgeString
        }

        private init(type: Atlassian.Jira.IssueTypeDefaultValueForgeStringFieldPayload.TypeValue, text: String?) {
            self.type = type
            self.text = text
        }
    }
}

extension Atlassian.Jira.IssueTypeDefaultValueForgeStringFieldPayload.TypeValue {
    public var description: String { rawValue }
}

extension Atlassian.Jira.IssueTypeDefaultValueForgeStringFieldPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case forgeString = "forge.string"
    }
}
