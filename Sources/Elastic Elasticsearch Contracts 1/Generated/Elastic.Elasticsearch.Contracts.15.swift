public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts1.Cat.Ml {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DataFrame: DataFrame.Interface, Sendable {
        public protocol Interface {
            var analytics: ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics { get }
        }
    }
}

extension ElasticElasticsearchContracts1.Cat.Ml.DataFrame: HTTP.Interface {}
