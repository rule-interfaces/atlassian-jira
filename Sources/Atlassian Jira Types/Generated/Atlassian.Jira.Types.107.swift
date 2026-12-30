public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JQLReferenceData: Hashable, Sendable, JSON.Coded {
        @Named("jqlReservedWords")
        public var jqlReservedWords: [String]?
        @Named("visibleFieldNames")
        public var visibleFieldNames: [Atlassian.Jira.FieldReferenceData]?
        @Named("visibleFunctionNames")
        public var visibleFunctionNames: [Atlassian.Jira.FunctionReferenceData]?

        public init(jqlReservedWords: [String]? = nil, visibleFieldNames: [Atlassian.Jira.FieldReferenceData]? = nil, visibleFunctionNames: [Atlassian.Jira.FunctionReferenceData]? = nil) {
            self.jqlReservedWords = jqlReservedWords
            self.visibleFieldNames = visibleFieldNames
            self.visibleFunctionNames = visibleFunctionNames
        }
    }
}
