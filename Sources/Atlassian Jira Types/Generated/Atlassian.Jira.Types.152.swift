public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SingleRedactionRequest: Hashable, Sendable, JSON.Coded {
        @Named("contentItem")
        public var contentItem: Atlassian.Jira.ContentItem
        @Named("externalId")
        public var externalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var reason: String
        @Named("redactionPosition")
        public var redactionPosition: Atlassian.Jira.RedactionPosition

        public init(contentItem: Atlassian.Jira.ContentItem, externalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, reason: String, redactionPosition: Atlassian.Jira.RedactionPosition) {
            self.contentItem = contentItem
            self.externalId = externalId
            self.reason = reason
            self.redactionPosition = redactionPosition
        }
    }
}
