public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts4.Ingest {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Processor: Processor.Interface, Sendable {
        public protocol Interface {
            var grok: ElasticElasticsearchContracts4.Ingest.Processor.Grok { get }
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Processor: HTTP.Interface {}
