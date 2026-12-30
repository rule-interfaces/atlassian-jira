public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FailedWebhooks: Hashable, Sendable, JSON.Coded {
        @Named("maxResults")
        public var maxResults: Int32
        public var values: [Atlassian.Jira.FailedWebhook]
        public var next: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(maxResults: Int32, values: [Atlassian.Jira.FailedWebhook], next: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.maxResults = maxResults
            self.values = values
            self.next = next
        }
    }
}
