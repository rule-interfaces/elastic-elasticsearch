public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreateFrom: CreateFrom.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                source: String,
                dest: String,
                _ request: ElasticElasticsearchContracts3.CreateFrom.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.CreateFrom.Reply.CallAsFunction
            func put(
                source: String,
                dest: String,
                _ request: ElasticElasticsearchContracts3.CreateFrom.RequestValues.Put
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.CreateFrom.Reply.Put
        }
    }
}

extension ElasticElasticsearchContracts3.CreateFrom: HTTP.Interface {}

extension ElasticElasticsearchContracts3.CreateFrom.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_create_from"
        \.source
        \.dest
        HTTP.Body.json(ElasticElasticsearchContracts3.CreateFrom.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts3.CreateFrom.Put: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_create_from"
        \.source
        \.dest
        HTTP.Body.json(ElasticElasticsearchContracts3.CreateFrom.RequestValues.Put.self)
    }
}

extension ElasticElasticsearchContracts3.CreateFrom {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts3.CreateFrom.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var mappingsOverride: Elastic.Elasticsearch.MappingTypeMapping?
        public var settingsOverride: Elastic.Elasticsearch.IndicesIndexSettings?
        public var removeIndexBlocks: Bool?

        @inline(never)
        public init(mappingsOverride: Elastic.Elasticsearch.MappingTypeMapping? = nil, settingsOverride: Elastic.Elasticsearch.IndicesIndexSettings? = nil, removeIndexBlocks: Bool? = nil) {
            self.mappingsOverride = mappingsOverride
            self.settingsOverride = settingsOverride
            self.removeIndexBlocks = removeIndexBlocks
        }
    }
}

extension ElasticElasticsearchContracts3.CreateFrom.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Put: Hashable, Sendable, JSON.Coded {
        public var mappingsOverride: Elastic.Elasticsearch.MappingTypeMapping?
        public var settingsOverride: Elastic.Elasticsearch.IndicesIndexSettings?
        public var removeIndexBlocks: Bool?

        @inline(never)
        public init(mappingsOverride: Elastic.Elasticsearch.MappingTypeMapping? = nil, settingsOverride: Elastic.Elasticsearch.IndicesIndexSettings? = nil, removeIndexBlocks: Bool? = nil) {
            self.mappingsOverride = mappingsOverride
            self.settingsOverride = settingsOverride
            self.removeIndexBlocks = removeIndexBlocks
        }
    }
}

extension ElasticElasticsearchContracts3.CreateFrom {
    public enum Reply {}
}

extension ElasticElasticsearchContracts3.CreateFrom.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var acknowledged: Bool
        public var index: String
        public var shardsAcknowledged: Bool

        public init(acknowledged: Bool, index: String, shardsAcknowledged: Bool) {
            self.acknowledged = acknowledged
            self.index = index
            self.shardsAcknowledged = shardsAcknowledged
        }
    }
}

extension ElasticElasticsearchContracts3.CreateFrom.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Put: Hashable, Sendable, JSON.Coded {
        public var acknowledged: Bool
        public var index: String
        public var shardsAcknowledged: Bool

        public init(acknowledged: Bool, index: String, shardsAcknowledged: Bool) {
            self.acknowledged = acknowledged
            self.index = index
            self.shardsAcknowledged = shardsAcknowledged
        }
    }
}
