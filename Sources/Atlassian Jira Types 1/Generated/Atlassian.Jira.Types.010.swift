import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationRole: Hashable, Sendable, JSON.Coded {
        @Named("defaultGroups")
        public var defaultGroups: [String]?
        @Named("defaultGroupsDetails")
        public var defaultGroupsDetails: [Atlassian.Jira.GroupName]?
        public var defined: Bool?
        @Named("groupDetails")
        public var groupDetails: [Atlassian.Jira.GroupName]?
        public var groups: [String]?
        @Named("hasUnlimitedSeats")
        public var hasUnlimitedSeats: Bool?
        public var key: String?
        public var name: String?
        @Named("numberOfSeats")
        public var numberOfSeats: Int32?
        public var platform: Bool?
        @Named("remainingSeats")
        public var remainingSeats: Int32?
        @Named("selectedByDefault")
        public var selectedByDefault: Bool?
        @Named("userCount")
        public var userCount: Int32?
        @Named("userCountDescription")
        public var userCountDescription: String?

        public init(
            defaultGroups: [String]? = nil,
            defaultGroupsDetails: [Atlassian.Jira.GroupName]? = nil,
            defined: Bool? = nil,
            groupDetails: [Atlassian.Jira.GroupName]? = nil,
            groups: [String]? = nil,
            hasUnlimitedSeats: Bool? = nil,
            key: String? = nil,
            name: String? = nil,
            numberOfSeats: Int32? = nil,
            platform: Bool? = nil,
            remainingSeats: Int32? = nil,
            selectedByDefault: Bool? = nil,
            userCount: Int32? = nil,
            userCountDescription: String? = nil
        ) {
            self.defaultGroups = defaultGroups
            self.defaultGroupsDetails = defaultGroupsDetails
            self.defined = defined
            self.groupDetails = groupDetails
            self.groups = groups
            self.hasUnlimitedSeats = hasUnlimitedSeats
            self.key = key
            self.name = name
            self.numberOfSeats = numberOfSeats
            self.platform = platform
            self.remainingSeats = remainingSeats
            self.selectedByDefault = selectedByDefault
            self.userCount = userCount
            self.userCountDescription = userCountDescription
        }
    }
}
