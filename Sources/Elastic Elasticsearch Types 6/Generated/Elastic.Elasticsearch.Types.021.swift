public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesGetAliasIndexAliases: Hashable, Sendable, JSON.Coded {
        public var aliases: [String: Elastic.Elasticsearch.IndicesAliasDefinition]

        public init(aliases: [String: Elastic.Elasticsearch.IndicesAliasDefinition]) {
            self.aliases = aliases
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesUpdateAliasesAction: Hashable, Sendable, JSON.Coded {
        public var add: Elastic.Elasticsearch.IndicesUpdateAliasesAddAction?
        public var remove: Elastic.Elasticsearch.IndicesUpdateAliasesRemoveAction?
        public var removeIndex: Elastic.Elasticsearch.IndicesUpdateAliasesRemoveIndexAction?

        public init(
            add: Elastic.Elasticsearch.IndicesUpdateAliasesAddAction? = nil,
            remove: Elastic.Elasticsearch.IndicesUpdateAliasesRemoveAction? = nil,
            removeIndex: Elastic.Elasticsearch.IndicesUpdateAliasesRemoveIndexAction? = nil
        ) {
            self.add = add
            self.remove = remove
            self.removeIndex = removeIndex
        }
    }
}
