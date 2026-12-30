import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldSchemeToFieldsPartialFailure: Hashable, Sendable, JSON.Coded {
        @Named("fieldId")
        public var fieldId: String
        @Named("schemeId")
        public var schemeId: Int64
        public var success: Bool
        @Named("workTypeIds")
        public var workTypeIds: [Int64]
        public var error: String?

        public init(fieldId: String, schemeId: Int64, success: Bool, workTypeIds: [Int64], error: String? = nil) {
            self.fieldId = fieldId
            self.schemeId = schemeId
            self.success = success
            self.workTypeIds = workTypeIds
            self.error = error
        }
    }
}
