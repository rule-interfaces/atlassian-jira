public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimplifiedHierarchyLevel: Hashable, Sendable, JSON.Coded {
        @Named("aboveLevelId")
        public var aboveLevelId: Int64?
        @Named("belowLevelId")
        public var belowLevelId: Int64?
        @Named("externalUuid")
        public var externalUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("hierarchyLevelNumber")
        public var hierarchyLevelNumber: Int32?
        public var id: Int64?
        @Named("issueTypeIds")
        public var issueTypeIds: [Int64]?
        public var level: Int32?
        public var name: String?
        @Named("projectConfigurationId")
        public var projectConfigurationId: Int64?

        public init(
            aboveLevelId: Int64? = nil,
            belowLevelId: Int64? = nil,
            externalUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            hierarchyLevelNumber: Int32? = nil,
            id: Int64? = nil,
            issueTypeIds: [Int64]? = nil,
            level: Int32? = nil,
            name: String? = nil,
            projectConfigurationId: Int64? = nil
        ) {
            self.aboveLevelId = aboveLevelId
            self.belowLevelId = belowLevelId
            self.externalUuid = externalUuid
            self.hierarchyLevelNumber = hierarchyLevelNumber
            self.id = id
            self.issueTypeIds = issueTypeIds
            self.level = level
            self.name = name
            self.projectConfigurationId = projectConfigurationId
        }
    }
}
