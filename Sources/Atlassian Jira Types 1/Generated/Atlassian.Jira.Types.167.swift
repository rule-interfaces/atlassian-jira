import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldSchemeToProjectsPartialFailure: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: Int64
        @Named("schemeId")
        public var schemeId: Int64
        public var success: Bool
        public var error: String?

        public init(projectId: Int64, schemeId: Int64, success: Bool, error: String? = nil) {
            self.projectId = projectId
            self.schemeId = schemeId
            self.success = success
            self.error = error
        }
    }
}
