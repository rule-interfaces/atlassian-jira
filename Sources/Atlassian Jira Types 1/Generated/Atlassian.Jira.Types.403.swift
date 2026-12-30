import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeDefaultValueProjectPayload: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        public let type: Atlassian.Jira.IssueTypeDefaultValueProjectPayload.TypeValue

        public init(projectId: String) {
            self.projectId = projectId
            self.type = .project
        }

        private init(projectId: String, type: Atlassian.Jira.IssueTypeDefaultValueProjectPayload.TypeValue) {
            self.projectId = projectId
            self.type = type
        }
    }
}

extension Atlassian.Jira.IssueTypeDefaultValueProjectPayload.TypeValue {
    public var description: String { rawValue }
}

extension Atlassian.Jira.IssueTypeDefaultValueProjectPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case project
    }
}
