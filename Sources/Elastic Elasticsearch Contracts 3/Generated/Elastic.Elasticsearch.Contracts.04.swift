public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts3.Migration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reindex: Reindex.Interface, Sendable {
        public protocol Interface {
            var status: ElasticElasticsearchContracts3.Migration.Reindex.Status { get }
            func cancel(index: String) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func callAsFunction(
                _ request: ElasticElasticsearchContracts3.Migration.Reindex.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
        }
    }
}

extension ElasticElasticsearchContracts3.Migration.Reindex: HTTP.Interface {}

extension ElasticElasticsearchContracts3.Migration.Reindex.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_migration/reindex"
        \.index
        "_cancel"
    }
}

extension ElasticElasticsearchContracts3.Migration.Reindex.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_migration/reindex"
        HTTP.Body.json(ElasticElasticsearchContracts3.Migration.Reindex.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts3.Migration.Reindex {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts3.Migration.Reindex.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public let mode: ElasticElasticsearchContracts3.Migration.Reindex.RequestValues.CallAsFunction.Mode
        public var source: Elastic.Elasticsearch.IndicesMigrateReindexSourceIndex

        public init(source: Elastic.Elasticsearch.IndicesMigrateReindexSourceIndex) {
            self.source = source
            self.mode = .upgrade
        }

        private init(mode: ElasticElasticsearchContracts3.Migration.Reindex.RequestValues.CallAsFunction.Mode, source: Elastic.Elasticsearch.IndicesMigrateReindexSourceIndex) {
            self.mode = mode
            self.source = source
        }
    }
}

extension ElasticElasticsearchContracts3.Migration.Reindex.RequestValues.CallAsFunction.Mode {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts3.Migration.Reindex.RequestValues.CallAsFunction {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case upgrade
    }
}
