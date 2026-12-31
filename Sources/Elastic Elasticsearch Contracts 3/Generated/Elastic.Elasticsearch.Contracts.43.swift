public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_5
public import Elastic_Elasticsearch_Types_6
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rollover: Rollover.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                alias: String,
                _ query: ElasticElasticsearchContracts3.Rollover.RequestValues.CallAsFunctionAliasQuery2,
                _ request: ElasticElasticsearchContracts3.Rollover.RequestValues.CallAsFunctionAliasQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Rollover.Reply.CallAsFunctionAliasQuery
            func callAsFunction(
                alias: String,
                newIndex: String,
                _ query: ElasticElasticsearchContracts3.Rollover.RequestValues.CallAsFunctionAliasNewIndexQuery,
                _ request: ElasticElasticsearchContracts3.Rollover.RequestValues.CallAsFunctionAliasNewIndex
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Rollover.Reply.CallAsFunctionAliasNewIndex
        }
    }
}

extension ElasticElasticsearchContracts3.Rollover: HTTP.Interface {}

extension ElasticElasticsearchContracts3.Rollover.AliasQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_component_template/{}", "_dangling/{}", "_index_template/{}", "_inference/{}", "_scripts/{}", "_snapshot/{}", "_template/{}")
        \.alias
        "_rollover"
        HTTP.Query.form(ElasticElasticsearchContracts3.Rollover.RequestValues.CallAsFunctionAliasQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.Rollover.RequestValues.CallAsFunctionAliasQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Rollover.AliasNewIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except(
            "_create_from/{}/{}",
            "_delete_by_query/{}/_rethrottle",
            "_inference/{}/{}",
            "_ingest/{}/_simulate",
            "_nodes/{}/reload_secure_settings",
            "_query_rules/{}/_test",
            "_reindex/{}/_cancel",
            "_reindex/{}/_rethrottle",
            "_scripts/{}/{}",
            "_snapshot/{}/_analyze",
            "_snapshot/{}/_cleanup",
            "_snapshot/{}/_verify",
            "_snapshot/{}/_verify_integrity",
            "_snapshot/{}/{}",
            "_streams/{}/_disable",
            "_streams/{}/_enable",
            "_tasks/{}/_cancel",
            "_transform/{}/_preview",
            "_transform/{}/_reset",
            "_transform/{}/_schedule_now",
            "_transform/{}/_start",
            "_transform/{}/_stop",
            "_transform/{}/_update",
            "_update_by_query/{}/_rethrottle"
        )
        \.alias
        "_rollover"
        \.newIndex
        HTTP.Query.form(ElasticElasticsearchContracts3.Rollover.RequestValues.CallAsFunctionAliasNewIndexQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.Rollover.RequestValues.CallAsFunctionAliasNewIndex.self)
    }
}

extension ElasticElasticsearchContracts3.Rollover {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts3.Rollover.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionAliasQuery2: Hashable, Sendable, Form.Coded {
        public var dryRun: Bool?
        public var masterTimeout: String?
        public var timeout: String?
        public var waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm?
        public var lazy: Bool?

        public init(dryRun: Bool? = nil, masterTimeout: String? = nil, timeout: String? = nil, waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil, lazy: Bool? = nil) {
            self.dryRun = dryRun
            self.masterTimeout = masterTimeout
            self.timeout = timeout
            self.waitForActiveShards = waitForActiveShards
            self.lazy = lazy
        }
    }
}

extension ElasticElasticsearchContracts3.Rollover.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionAliasQuery: Hashable, Sendable, JSON.Coded {
        public var aliases: [String: Elastic.Elasticsearch.IndicesAlias]?
        public var conditions: Elastic.Elasticsearch.IndicesRolloverRolloverConditions?
        public var mappings: Elastic.Elasticsearch.MappingTypeMapping?
        public var settings: [String: JSON]?

        public init(
            aliases: [String: Elastic.Elasticsearch.IndicesAlias]? = nil,
            conditions: Elastic.Elasticsearch.IndicesRolloverRolloverConditions? = nil,
            mappings: Elastic.Elasticsearch.MappingTypeMapping? = nil,
            settings: [String: JSON]? = nil
        ) {
            self.aliases = aliases
            self.conditions = conditions
            self.mappings = mappings
            self.settings = settings
        }
    }
}

extension ElasticElasticsearchContracts3.Rollover.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionAliasNewIndexQuery: Hashable, Sendable, Form.Coded {
        public var dryRun: Bool?
        public var masterTimeout: String?
        public var timeout: String?
        public var waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm?
        public var lazy: Bool?

        public init(dryRun: Bool? = nil, masterTimeout: String? = nil, timeout: String? = nil, waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil, lazy: Bool? = nil) {
            self.dryRun = dryRun
            self.masterTimeout = masterTimeout
            self.timeout = timeout
            self.waitForActiveShards = waitForActiveShards
            self.lazy = lazy
        }
    }
}

extension ElasticElasticsearchContracts3.Rollover.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionAliasNewIndex: Hashable, Sendable, JSON.Coded {
        public var aliases: [String: Elastic.Elasticsearch.IndicesAlias]?
        public var conditions: Elastic.Elasticsearch.IndicesRolloverRolloverConditions?
        public var mappings: Elastic.Elasticsearch.MappingTypeMapping?
        public var settings: [String: JSON]?

        public init(
            aliases: [String: Elastic.Elasticsearch.IndicesAlias]? = nil,
            conditions: Elastic.Elasticsearch.IndicesRolloverRolloverConditions? = nil,
            mappings: Elastic.Elasticsearch.MappingTypeMapping? = nil,
            settings: [String: JSON]? = nil
        ) {
            self.aliases = aliases
            self.conditions = conditions
            self.mappings = mappings
            self.settings = settings
        }
    }
}

extension ElasticElasticsearchContracts3.Rollover {
    public enum Reply {}
}

extension ElasticElasticsearchContracts3.Rollover.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionAliasQuery: Hashable, Sendable, JSON.Coded {
        public var acknowledged: Bool
        public var conditions: [String: Bool]
        public var dryRun: Bool
        public var newIndex: String
        public var oldIndex: String
        public var rolledOver: Bool
        public var shardsAcknowledged: Bool

        public init(acknowledged: Bool, conditions: [String: Bool], dryRun: Bool, newIndex: String, oldIndex: String, rolledOver: Bool, shardsAcknowledged: Bool) {
            self.acknowledged = acknowledged
            self.conditions = conditions
            self.dryRun = dryRun
            self.newIndex = newIndex
            self.oldIndex = oldIndex
            self.rolledOver = rolledOver
            self.shardsAcknowledged = shardsAcknowledged
        }
    }
}

extension ElasticElasticsearchContracts3.Rollover.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionAliasNewIndex: Hashable, Sendable, JSON.Coded {
        public var acknowledged: Bool
        public var conditions: [String: Bool]
        public var dryRun: Bool
        public var newIndex: String
        public var oldIndex: String
        public var rolledOver: Bool
        public var shardsAcknowledged: Bool

        public init(acknowledged: Bool, conditions: [String: Bool], dryRun: Bool, newIndex: String, oldIndex: String, rolledOver: Bool, shardsAcknowledged: Bool) {
            self.acknowledged = acknowledged
            self.conditions = conditions
            self.dryRun = dryRun
            self.newIndex = newIndex
            self.oldIndex = oldIndex
            self.rolledOver = rolledOver
            self.shardsAcknowledged = shardsAcknowledged
        }
    }
}
