public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts3.DataStream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Modify: Modify.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: ElasticElasticsearchContracts3.DataStream.Modify.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Modify: HTTP.Interface {}

extension ElasticElasticsearchContracts3.DataStream.Modify.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_data_stream/_modify"
        HTTP.Body.json(ElasticElasticsearchContracts3.DataStream.Modify.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts3.DataStream.Modify {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts3.DataStream.Modify.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var actions: [Elastic.Elasticsearch.IndicesModifyDataStreamAction]

        public init(actions: [Elastic.Elasticsearch.IndicesModifyDataStreamAction]) {
            self.actions = actions
        }
    }
}
