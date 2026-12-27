public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Info: Info.Interface, Sendable {
        public protocol Interface {
            func get(target: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Info.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts1.Info: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Info.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_info"
        \.target
    }
}

extension ElasticElasticsearchContracts1.Info {
    public enum Reply {}
}

extension ElasticElasticsearchContracts1.Info.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var clusterName: String
        public var http: Elastic.Elasticsearch.NodesHttp?
        public var ingest: Elastic.Elasticsearch.NodesIngest?
        public var threadPool: [String: Elastic.Elasticsearch.NodesThreadCount]?
        public var script: Elastic.Elasticsearch.NodesScripting?

        public init(
            clusterName: String,
            http: Elastic.Elasticsearch.NodesHttp? = nil,
            ingest: Elastic.Elasticsearch.NodesIngest? = nil,
            threadPool: [String: Elastic.Elasticsearch.NodesThreadCount]? = nil,
            script: Elastic.Elasticsearch.NodesScripting? = nil
        ) {
            self.clusterName = clusterName
            self.http = http
            self.ingest = ingest
            self.threadPool = threadPool
            self.script = script
        }
    }
}
