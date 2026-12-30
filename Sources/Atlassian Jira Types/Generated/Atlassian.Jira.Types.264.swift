public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hierarchy: Hashable, Sendable, JSON.Coded {
        @Named("baseLevelId")
        public var baseLevelId: Int64?
        public var levels: [Atlassian.Jira.SimplifiedHierarchyLevel]?

        public init(baseLevelId: Int64? = nil, levels: [Atlassian.Jira.SimplifiedHierarchyLevel]? = nil) {
            self.baseLevelId = baseLevelId
            self.levels = levels
        }
    }
}
