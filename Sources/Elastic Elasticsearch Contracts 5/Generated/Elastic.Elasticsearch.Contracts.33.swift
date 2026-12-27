public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts5.Ml {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DataFrame: DataFrame.Interface, Sendable {
        public protocol Interface {
            var analytics: ElasticElasticsearchContracts5.Ml.DataFrame.Analytics { get }
            var evaluate: ElasticElasticsearchContracts5.Ml.DataFrame.Evaluate { get }
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame: HTTP.Interface {}
