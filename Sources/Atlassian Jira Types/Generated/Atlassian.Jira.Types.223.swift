public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuccessOrErrorResults: Hashable, Sendable, JSON.Coded {
        public var error: Atlassian.Jira.RemoveFieldParametersResultError?
        @Named("fieldId")
        public var fieldId: String?
        @Named("schemeId")
        public var schemeId: Int64?
        public var success: Bool?
        @Named("workTypeIds")
        public var workTypeIds: [Int64]?

        public init(error: Atlassian.Jira.RemoveFieldParametersResultError? = nil, fieldId: String? = nil, schemeId: Int64? = nil, success: Bool? = nil, workTypeIds: [Int64]? = nil) {
            self.error = error
            self.fieldId = fieldId
            self.schemeId = schemeId
            self.success = success
            self.workTypeIds = workTypeIds
        }
    }
}
