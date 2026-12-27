public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts1.Cat {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ml: Ml.Interface, Sendable {
        public protocol Interface {
            var dataFrame: ElasticElasticsearchContracts1.Cat.Ml.DataFrame { get }
            var datafeeds: ElasticElasticsearchContracts1.Cat.Ml.Datafeeds { get }
            var anomalyDetectors: ElasticElasticsearchContracts1.Cat.Ml.AnomalyDetectors { get }
            var trainedModels: ElasticElasticsearchContracts1.Cat.Ml.TrainedModels { get }
        }
    }
}

extension ElasticElasticsearchContracts1.Cat.Ml: HTTP.Interface {}
