import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectField: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("fieldId")
        public var fieldId: String?
        @Named("isRequired")
        public var isRequired: Bool?
        @Named("projectId")
        public var projectId: Int64?
        @Named("workTypeId")
        public var workTypeId: Int64?

        public init(description: String? = nil, fieldId: String? = nil, isRequired: Bool? = nil, projectId: Int64? = nil, workTypeId: Int64? = nil) {
            self.description = description
            self.fieldId = fieldId
            self.isRequired = isRequired
            self.projectId = projectId
            self.workTypeId = workTypeId
        }
    }
}
