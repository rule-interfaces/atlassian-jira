import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssociatedItem: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        @Named("parentId")
        public var parentId: String?
        @Named("parentName")
        public var parentName: String?
        @Named("typeName")
        public var typeName: String?

        public init(id: String? = nil, name: String? = nil, parentId: String? = nil, parentName: String? = nil, typeName: String? = nil) {
            self.id = id
            self.name = name
            self.parentId = parentId
            self.parentName = parentName
            self.typeName = typeName
        }
    }
}
