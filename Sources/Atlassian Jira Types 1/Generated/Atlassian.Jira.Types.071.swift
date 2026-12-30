public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Avatar: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("fileName")
        public var fileName: String?
        @Named("isDeletable")
        public var isDeletable: Bool?
        @Named("isSelected")
        public var isSelected: Bool?
        @Named("isSystemAvatar")
        public var isSystemAvatar: Bool?
        public var owner: String?
        public var urls: [String: Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(
            id: String,
            fileName: String? = nil,
            isDeletable: Bool? = nil,
            isSelected: Bool? = nil,
            isSystemAvatar: Bool? = nil,
            owner: String? = nil,
            urls: [String: Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.fileName = fileName
            self.isDeletable = isDeletable
            self.isSelected = isSelected
            self.isSystemAvatar = isSystemAvatar
            self.owner = owner
            self.urls = urls
            self.additional = additional
        }
    }
}
