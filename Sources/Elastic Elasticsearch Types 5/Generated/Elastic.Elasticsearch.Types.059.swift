public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsScriptedMetricAggregation: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var missing: Elastic.Elasticsearch.AggregationsMissing?
        public var script: Elastic.Elasticsearch.Script?
        public var combineScript: Elastic.Elasticsearch.Script?
        public var initScript: Elastic.Elasticsearch.Script?
        public var mapScript: Elastic.Elasticsearch.Script?
        public var params: [String: JSON]?
        public var reduceScript: Elastic.Elasticsearch.Script?

        public init(
            field: String? = nil,
            missing: Elastic.Elasticsearch.AggregationsMissing? = nil,
            script: Elastic.Elasticsearch.Script? = nil,
            combineScript: Elastic.Elasticsearch.Script? = nil,
            initScript: Elastic.Elasticsearch.Script? = nil,
            mapScript: Elastic.Elasticsearch.Script? = nil,
            params: [String: JSON]? = nil,
            reduceScript: Elastic.Elasticsearch.Script? = nil
        ) {
            self.field = field
            self.missing = missing
            self.script = script
            self.combineScript = combineScript
            self.initScript = initScript
            self.mapScript = mapScript
            self.params = params
            self.reduceScript = reduceScript
        }
    }
}
