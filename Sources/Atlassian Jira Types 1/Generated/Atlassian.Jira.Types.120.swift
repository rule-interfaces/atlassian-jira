import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimpleLink: Hashable, Sendable, JSON.Coded {
        public var href: String?
        @Named("iconClass")
        public var iconClass: String?
        public var id: String?
        public var label: String?
        @Named("styleClass")
        public var styleClass: String?
        public var title: String?
        public var weight: Int32?

        public init(href: String? = nil, iconClass: String? = nil, id: String? = nil, label: String? = nil, styleClass: String? = nil, title: String? = nil, weight: Int32? = nil) {
            self.href = href
            self.iconClass = iconClass
            self.id = id
            self.label = label
            self.styleClass = styleClass
            self.title = title
            self.weight = weight
        }
    }
}
