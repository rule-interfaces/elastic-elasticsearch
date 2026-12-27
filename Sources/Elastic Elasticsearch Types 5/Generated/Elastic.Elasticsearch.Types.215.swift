import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslFunctionScoreContainer: Hashable, Sendable, JSON.Coded {
        public var filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var weight: Double?
        @Named("_name")
        public var name: String?
        public var exp: Elastic.Elasticsearch.QueryDslDecayFunction?
        public var gauss: Elastic.Elasticsearch.QueryDslDecayFunction?
        public var linear: Elastic.Elasticsearch.QueryDslDecayFunction?
        public var fieldValueFactor: Elastic.Elasticsearch.QueryDslFieldValueFactorScoreFunction?
        public var randomScore: Elastic.Elasticsearch.QueryDslRandomScoreFunction?
        public var scriptScore: Elastic.Elasticsearch.QueryDslScriptScoreFunction?

        public init(
            filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            weight: Double? = nil,
            name: String? = nil,
            exp: Elastic.Elasticsearch.QueryDslDecayFunction? = nil,
            gauss: Elastic.Elasticsearch.QueryDslDecayFunction? = nil,
            linear: Elastic.Elasticsearch.QueryDslDecayFunction? = nil,
            fieldValueFactor: Elastic.Elasticsearch.QueryDslFieldValueFactorScoreFunction? = nil,
            randomScore: Elastic.Elasticsearch.QueryDslRandomScoreFunction? = nil,
            scriptScore: Elastic.Elasticsearch.QueryDslScriptScoreFunction? = nil
        ) {
            self.filter = filter
            self.weight = weight
            self.name = name
            self.exp = exp
            self.gauss = gauss
            self.linear = linear
            self.fieldValueFactor = fieldValueFactor
            self.randomScore = randomScore
            self.scriptScore = scriptScore
        }
    }
}
