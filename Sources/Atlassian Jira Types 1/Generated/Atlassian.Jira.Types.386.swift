import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowDocumentVersion: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("versionNumber")
        public var versionNumber: Int64?

        public init(id: String? = nil, versionNumber: Int64? = nil) {
            self.id = id
            self.versionNumber = versionNumber
        }
    }
}
