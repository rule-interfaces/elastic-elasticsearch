public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlTokenizationConfigContainer: Hashable, Sendable, JSON.Coded {
        public var bert: Elastic.Elasticsearch.MlNlpBertTokenizationConfig?
        public var bertJa: Elastic.Elasticsearch.MlNlpBertTokenizationConfig?
        public var mpnet: Elastic.Elasticsearch.MlNlpBertTokenizationConfig?
        public var roberta: Elastic.Elasticsearch.MlNlpRobertaTokenizationConfig?
        public var xlmRoberta: Elastic.Elasticsearch.MlXlmRobertaTokenizationConfig?

        public init(
            bert: Elastic.Elasticsearch.MlNlpBertTokenizationConfig? = nil,
            bertJa: Elastic.Elasticsearch.MlNlpBertTokenizationConfig? = nil,
            mpnet: Elastic.Elasticsearch.MlNlpBertTokenizationConfig? = nil,
            roberta: Elastic.Elasticsearch.MlNlpRobertaTokenizationConfig? = nil,
            xlmRoberta: Elastic.Elasticsearch.MlXlmRobertaTokenizationConfig? = nil
        ) {
            self.bert = bert
            self.bertJa = bertJa
            self.mpnet = mpnet
            self.roberta = roberta
            self.xlmRoberta = xlmRoberta
        }
    }
}
