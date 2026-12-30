public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditRecord: Hashable, Sendable, JSON.Coded {
        @Named("associatedItems")
        public var associatedItems: [Atlassian.Jira.AssociatedItem]?
        @Named("authorKey")
        public var authorKey: String?
        public var category: String?
        @Named("changedValues")
        public var changedValues: [Atlassian.Jira.ChangedValue]?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("eventSource")
        public var eventSource: String?
        public var id: Int64?
        @Named("objectItem")
        public var objectItem: Atlassian.Jira.AssociatedItem?
        @Named("remoteAddress")
        public var remoteAddress: String?
        public var summary: String?

        public init(
            associatedItems: [Atlassian.Jira.AssociatedItem]? = nil,
            authorKey: String? = nil,
            category: String? = nil,
            changedValues: [Atlassian.Jira.ChangedValue]? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            eventSource: String? = nil,
            id: Int64? = nil,
            objectItem: Atlassian.Jira.AssociatedItem? = nil,
            remoteAddress: String? = nil,
            summary: String? = nil
        ) {
            self.associatedItems = associatedItems
            self.authorKey = authorKey
            self.category = category
            self.changedValues = changedValues
            self.created = created
            self.description = description
            self.eventSource = eventSource
            self.id = id
            self.objectItem = objectItem
            self.remoteAddress = remoteAddress
            self.summary = summary
        }
    }
}
