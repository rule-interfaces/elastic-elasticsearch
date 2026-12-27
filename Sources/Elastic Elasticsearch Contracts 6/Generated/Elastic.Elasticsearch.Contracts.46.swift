public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts6.Snapshot {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clone: Clone.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                repository: String,
                snapshot: String,
                targetSnapshot: String,
                _ query: ElasticElasticsearchContracts6.Snapshot.Clone.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts6.Snapshot.Clone.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Clone: HTTP.Interface {}

extension ElasticElasticsearchContracts6.Snapshot.Clone.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_snapshot"
        \.repository
        \.snapshot
        "_clone"
        \.targetSnapshot
        HTTP.Query.form(ElasticElasticsearchContracts6.Snapshot.Clone.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts6.Snapshot.Clone.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Clone {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts6.Snapshot.Clone.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?

        public init(masterTimeout: String? = nil) {
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Clone.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var indices: String

        public init(indices: String) {
            self.indices = indices
        }
    }
}
