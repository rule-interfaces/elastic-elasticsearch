public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesGetIndexTemplateIndexTemplateItem: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var indexTemplate: Elastic.Elasticsearch.IndicesIndexTemplateWithRollover

        public init(name: String, indexTemplate: Elastic.Elasticsearch.IndicesIndexTemplateWithRollover) {
            self.name = name
            self.indexTemplate = indexTemplate
        }
    }
}
