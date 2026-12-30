public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct License: License.Interface, Sendable {
        public protocol Interface {
            var approximateLicenseCount: AtlassianJiraContracts3.License.ApproximateLicenseCount { get }
        }
    }
}

extension AtlassianJiraContracts3.License: HTTP.Interface {}
