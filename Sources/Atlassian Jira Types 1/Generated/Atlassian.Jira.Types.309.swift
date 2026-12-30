import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraVersionField: Hashable, Sendable, JSON.Coded {
        @Named("versionId")
        public var versionId: String?

        public init(versionId: String? = nil) {
            self.versionId = versionId
        }
    }
}
