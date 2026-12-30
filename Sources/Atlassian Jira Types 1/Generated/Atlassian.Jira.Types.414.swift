public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeDefaultValueForgeObjectFieldPayload: Hashable, Sendable, JSON.Coded {
        public let type: Atlassian.Jira.IssueTypeDefaultValueForgeObjectFieldPayload.TypeValue
        public var object: JSON?

        public init(object: JSON? = nil) {
            self.object = object
            self.type = .forgeObject
        }

        private init(type: Atlassian.Jira.IssueTypeDefaultValueForgeObjectFieldPayload.TypeValue, object: JSON?) {
            self.type = type
            self.object = object
        }
    }
}

extension Atlassian.Jira.IssueTypeDefaultValueForgeObjectFieldPayload.TypeValue {
    public var description: String { rawValue }
}

extension Atlassian.Jira.IssueTypeDefaultValueForgeObjectFieldPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case forgeObject = "forge.object"
    }
}
