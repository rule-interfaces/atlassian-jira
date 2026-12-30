import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeDefaultValueSingleVersionPayload: Hashable, Sendable, JSON.Coded {
        public let type: Atlassian.Jira.IssueTypeDefaultValueSingleVersionPayload.TypeValue
        @Named("versionId")
        public var versionId: String

        public init(versionId: String) {
            self.versionId = versionId
            self.type = .versionSingle
        }

        private init(type: Atlassian.Jira.IssueTypeDefaultValueSingleVersionPayload.TypeValue, versionId: String) {
            self.type = type
            self.versionId = versionId
        }
    }
}

extension Atlassian.Jira.IssueTypeDefaultValueSingleVersionPayload.TypeValue {
    public var description: String { rawValue }
}

extension Atlassian.Jira.IssueTypeDefaultValueSingleVersionPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case versionSingle = "version.single"
    }
}
