public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var columns: AtlassianJiraContracts4.Settings.Columns { get }
        }
    }
}

extension AtlassianJiraContracts4.Settings: HTTP.Interface {}
