public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServerInformation: Hashable, Sendable, JSON.Coded {
        @Named("baseUrl")
        public var baseUrl: String?
        @Named("buildDate")
        public var buildDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("buildNumber")
        public var buildNumber: Int32?
        @Named("deploymentType")
        public var deploymentType: String?
        @Named("displayUrl")
        public var displayUrl: String?
        @Named("displayUrlCSMHelpSeeker")
        public var displayUrlCsmHelpSeeker: String?
        @Named("displayUrlConfluence")
        public var displayUrlConfluence: String?
        @Named("displayUrlServicedeskHelpCenter")
        public var displayUrlServicedeskHelpCenter: String?
        @Named("healthChecks")
        public var healthChecks: [Atlassian.Jira.HealthCheckResult]?
        @Named("scmInfo")
        public var scmInfo: String?
        @Named("serverTime")
        public var serverTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("serverTimeZone")
        public var serverTimeZone: String?
        @Named("serverTitle")
        public var serverTitle: String?
        public var version: String?
        @Named("versionNumbers")
        public var versionNumbers: [Int32]?

        public init(
            baseUrl: String? = nil,
            buildDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            buildNumber: Int32? = nil,
            deploymentType: String? = nil,
            displayUrl: String? = nil,
            displayUrlCsmHelpSeeker: String? = nil,
            displayUrlConfluence: String? = nil,
            displayUrlServicedeskHelpCenter: String? = nil,
            healthChecks: [Atlassian.Jira.HealthCheckResult]? = nil,
            scmInfo: String? = nil,
            serverTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            serverTimeZone: String? = nil,
            serverTitle: String? = nil,
            version: String? = nil,
            versionNumbers: [Int32]? = nil
        ) {
            self.baseUrl = baseUrl
            self.buildDate = buildDate
            self.buildNumber = buildNumber
            self.deploymentType = deploymentType
            self.displayUrl = displayUrl
            self.displayUrlCsmHelpSeeker = displayUrlCsmHelpSeeker
            self.displayUrlConfluence = displayUrlConfluence
            self.displayUrlServicedeskHelpCenter = displayUrlServicedeskHelpCenter
            self.healthChecks = healthChecks
            self.scmInfo = scmInfo
            self.serverTime = serverTime
            self.serverTimeZone = serverTimeZone
            self.serverTitle = serverTitle
            self.version = version
            self.versionNumbers = versionNumbers
        }
    }
}
