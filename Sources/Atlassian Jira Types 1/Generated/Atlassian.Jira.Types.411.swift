import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeDefaultValueMultipleVersionPayload: Hashable, Sendable, JSON.Coded {
        public let type: Atlassian.Jira.IssueTypeDefaultValueMultipleVersionPayload.TypeValue
        @Named("versionIds")
        public var versionIds: [String]

        public init(versionIds: [String]) {
            self.versionIds = versionIds
            self.type = .versionMultiple
        }

        private init(type: Atlassian.Jira.IssueTypeDefaultValueMultipleVersionPayload.TypeValue, versionIds: [String]) {
            self.type = type
            self.versionIds = versionIds
        }
    }
}

extension Atlassian.Jira.IssueTypeDefaultValueMultipleVersionPayload.TypeValue {
    public var description: String { rawValue }
}

extension Atlassian.Jira.IssueTypeDefaultValueMultipleVersionPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case versionMultiple = "version.multiple"
    }
}
