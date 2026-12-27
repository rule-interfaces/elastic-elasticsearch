public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts3.Migration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deprecations: Deprecations.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Migration.Deprecations.Reply.Get
            func get(index: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Migration.Deprecations.Reply.GetIndex
        }
    }
}

extension ElasticElasticsearchContracts3.Migration.Deprecations: HTTP.Interface {}

extension ElasticElasticsearchContracts3.Migration.Deprecations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_migration/deprecations"
    }
}

extension ElasticElasticsearchContracts3.Migration.Deprecations.GetIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_inference/{}/{}", "_nodes/{}/{}", "_snapshot/{}/{}", "_synonyms/{}/{}")
        \.index
        "_migration/deprecations"
    }
}

extension ElasticElasticsearchContracts3.Migration.Deprecations {
    public enum Reply {}
}

extension ElasticElasticsearchContracts3.Migration.Deprecations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var clusterSettings: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation]
        public var indexSettings: [String: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation]]
        public var dataStreams: [String: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation]]
        public var nodeSettings: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation]
        public var mlSettings: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation]
        public var templates: [String: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation]]
        public var ilmPolicies: [String: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation]]
        public var repositories: [String: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation]]

        public init(
            clusterSettings: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation],
            indexSettings: [String: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation]],
            dataStreams: [String: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation]],
            nodeSettings: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation],
            mlSettings: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation],
            templates: [String: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation]],
            ilmPolicies: [String: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation]],
            repositories: [String: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation]]
        ) {
            self.clusterSettings = clusterSettings
            self.indexSettings = indexSettings
            self.dataStreams = dataStreams
            self.nodeSettings = nodeSettings
            self.mlSettings = mlSettings
            self.templates = templates
            self.ilmPolicies = ilmPolicies
            self.repositories = repositories
        }
    }
}

extension ElasticElasticsearchContracts3.Migration.Deprecations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var clusterSettings: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation]
        public var indexSettings: [String: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation]]
        public var dataStreams: [String: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation]]
        public var nodeSettings: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation]
        public var mlSettings: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation]
        public var templates: [String: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation]]
        public var ilmPolicies: [String: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation]]
        public var repositories: [String: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation]]

        public init(
            clusterSettings: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation],
            indexSettings: [String: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation]],
            dataStreams: [String: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation]],
            nodeSettings: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation],
            mlSettings: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation],
            templates: [String: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation]],
            ilmPolicies: [String: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation]],
            repositories: [String: [Elastic.Elasticsearch.MigrationDeprecationsDeprecation]]
        ) {
            self.clusterSettings = clusterSettings
            self.indexSettings = indexSettings
            self.dataStreams = dataStreams
            self.nodeSettings = nodeSettings
            self.mlSettings = mlSettings
            self.templates = templates
            self.ilmPolicies = ilmPolicies
            self.repositories = repositories
        }
    }
}
