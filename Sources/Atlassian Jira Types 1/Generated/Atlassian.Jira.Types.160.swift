import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateFieldSchemeParametersPartialFailure: Hashable, Sendable, JSON.Coded {
        @Named("fieldId")
        public var fieldId: String
        @Named("schemeId")
        public var schemeId: Int64
        public var success: Bool
        public var error: String?
        @Named("workTypeId")
        public var workTypeId: Int64?

        public init(fieldId: String, schemeId: Int64, success: Bool, error: String? = nil, workTypeId: Int64? = nil) {
            self.fieldId = fieldId
            self.schemeId = schemeId
            self.success = success
            self.error = error
            self.workTypeId = workTypeId
        }
    }
}
