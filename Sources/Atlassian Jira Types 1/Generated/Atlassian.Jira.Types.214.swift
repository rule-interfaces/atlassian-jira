import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForgePanelProjectPinStatus: Hashable, Sendable, JSON.Coded {
        public var error: String?
        public var pinned: Bool?
        @Named("pinnedAt")
        public var pinnedAt: Int64?
        @Named("projectIdOrKey")
        public var projectIdOrKey: String?

        public init(error: String? = nil, pinned: Bool? = nil, pinnedAt: Int64? = nil, projectIdOrKey: String? = nil) {
            self.error = error
            self.pinned = pinned
            self.pinnedAt = pinnedAt
            self.projectIdOrKey = projectIdOrKey
        }
    }
}
