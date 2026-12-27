public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Eql: Eql.Interface, Sendable {
        public protocol Interface {
            var search: ElasticElasticsearchContracts2.Eql.Search { get }
        }
    }
}

extension ElasticElasticsearchContracts2.Eql: HTTP.Interface {}
