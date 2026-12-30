public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VersionIssueCounts: Hashable, Sendable, JSON.Coded {
        @Named("customFieldUsage")
        public var customFieldUsage: [Atlassian.Jira.VersionUsageInCustomField]?
        @Named("issueCountWithCustomFieldsShowingVersion")
        public var issueCountWithCustomFieldsShowingVersion: Int64?
        @Named("issuesAffectedCount")
        public var issuesAffectedCount: Int64?
        @Named("issuesFixedCount")
        public var issuesFixedCount: Int64?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            customFieldUsage: [Atlassian.Jira.VersionUsageInCustomField]? = nil,
            issueCountWithCustomFieldsShowingVersion: Int64? = nil,
            issuesAffectedCount: Int64? = nil,
            issuesFixedCount: Int64? = nil,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.customFieldUsage = customFieldUsage
            self.issueCountWithCustomFieldsShowingVersion = issueCountWithCustomFieldsShowingVersion
            self.issuesAffectedCount = issuesAffectedCount
            self.issuesFixedCount = issuesFixedCount
            self.`self` = _self
        }
    }
}
