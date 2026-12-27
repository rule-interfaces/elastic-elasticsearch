import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SortOptions: Hashable, Sendable, JSON.Coded {
        @Named("_score")
        public var score: Elastic.Elasticsearch.ScoreSort?
        @Named("_doc")
        public var doc: Elastic.Elasticsearch.ScoreSort?
        @Named("_geo_distance")
        public var geoDistance: Elastic.Elasticsearch.GeoDistanceSort?
        @Named("_script")
        public var script: Elastic.Elasticsearch.ScriptSort?
        @Rest
        public var additional: [String: Elastic.Elasticsearch.FieldSort]

        public init(
            score: Elastic.Elasticsearch.ScoreSort? = nil,
            doc: Elastic.Elasticsearch.ScoreSort? = nil,
            geoDistance: Elastic.Elasticsearch.GeoDistanceSort? = nil,
            script: Elastic.Elasticsearch.ScriptSort? = nil,
            additional: [String: Elastic.Elasticsearch.FieldSort] = [:]
        ) {
            self.score = score
            self.doc = doc
            self.geoDistance = geoDistance
            self.script = script
            self.additional = additional
        }
    }
}
