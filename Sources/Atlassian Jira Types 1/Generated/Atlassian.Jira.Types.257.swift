import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PriorityWithSequence: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("iconUrl")
        public var iconUrl: String?
        public var id: String?
        @Named("isDefault")
        public var isDefault: Bool?
        public var name: String?
        public var `self`: String?
        public var sequence: String?
        @Named("statusColor")
        public var statusColor: String?

        public init(
            description: String? = nil,
            iconUrl: String? = nil,
            id: String? = nil,
            isDefault: Bool? = nil,
            name: String? = nil,
            self _self: String? = nil,
            sequence: String? = nil,
            statusColor: String? = nil
        ) {
            self.description = description
            self.iconUrl = iconUrl
            self.id = id
            self.isDefault = isDefault
            self.name = name
            self.`self` = _self
            self.sequence = sequence
            self.statusColor = statusColor
        }
    }
}
