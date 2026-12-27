public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension ElasticElasticsearchContracts1.Cluster {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VotingConfigExclusions: VotingConfigExclusions.Interface, Sendable {
        public protocol Interface {
            func create(_ query: ElasticElasticsearchContracts1.Cluster.VotingConfigExclusions.Request.CreateQuery) async throws(Elastic.Elasticsearch.Failure) -> JSON
            func delete(_ query: ElasticElasticsearchContracts1.Cluster.VotingConfigExclusions.Request.DeleteQuery) async throws(Elastic.Elasticsearch.Failure) -> JSON
        }
    }
}

extension ElasticElasticsearchContracts1.Cluster.VotingConfigExclusions: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Cluster.VotingConfigExclusions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_cluster/voting_config_exclusions"
        HTTP.Query.form(ElasticElasticsearchContracts1.Cluster.VotingConfigExclusions.Request.CreateQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cluster.VotingConfigExclusions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_cluster/voting_config_exclusions"
        HTTP.Query.form(ElasticElasticsearchContracts1.Cluster.VotingConfigExclusions.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cluster.VotingConfigExclusions {
    public enum Request {}
}

extension ElasticElasticsearchContracts1.Cluster.VotingConfigExclusions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var nodeNames: Elastic.Elasticsearch.NamesForm?
        public var nodeIds: Elastic.Elasticsearch.IdsForm?
        public var masterTimeout: String?
        public var timeout: String?

        public init(nodeNames: Elastic.Elasticsearch.NamesForm? = nil, nodeIds: Elastic.Elasticsearch.IdsForm? = nil, masterTimeout: String? = nil, timeout: String? = nil) {
            self.nodeNames = nodeNames
            self.nodeIds = nodeIds
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts1.Cluster.VotingConfigExclusions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var waitForRemoval: Bool?

        public init(masterTimeout: String? = nil, waitForRemoval: Bool? = nil) {
            self.masterTimeout = masterTimeout
            self.waitForRemoval = waitForRemoval
        }
    }
}
