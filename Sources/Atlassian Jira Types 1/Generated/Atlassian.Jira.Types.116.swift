public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VersionRelatedWork: Hashable, Sendable, JSON.Coded {
        public var category: String
        @Named("issueId")
        public var issueId: Int64?
        @Named("relatedWorkId")
        public var relatedWorkId: String?
        public var title: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(category: String, issueId: Int64? = nil, relatedWorkId: String? = nil, title: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.category = category
            self.issueId = issueId
            self.relatedWorkId = relatedWorkId
            self.title = title
            self.url = url
        }
    }
}
