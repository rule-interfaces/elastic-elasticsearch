public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Remote: Remote.Interface, Sendable {
        public protocol Interface {
            var info: ElasticElasticsearchContracts2.Remote.Info { get }
        }
    }
}

extension ElasticElasticsearchContracts2.Remote: HTTP.Interface {}
