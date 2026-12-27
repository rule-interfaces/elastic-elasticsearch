public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            var query: ElasticElasticsearchContracts3.Validate.Query { get }
        }
    }
}

extension ElasticElasticsearchContracts3.Validate: HTTP.Interface {}
