public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherConditionContainer: Hashable, Sendable, JSON.Coded {
        public var always: JSON?
        public var arrayCompare: [String: Elastic.Elasticsearch.WatcherArrayCompareCondition]?
        public var compare: [String: [String: Elastic.Elasticsearch.FieldValue]]?
        public var never: JSON?
        public var script: Elastic.Elasticsearch.WatcherScriptCondition?

        public init(
            always: JSON? = nil,
            arrayCompare: [String: Elastic.Elasticsearch.WatcherArrayCompareCondition]? = nil,
            compare: [String: [String: Elastic.Elasticsearch.FieldValue]]? = nil,
            never: JSON? = nil,
            script: Elastic.Elasticsearch.WatcherScriptCondition? = nil
        ) {
            self.always = always
            self.arrayCompare = arrayCompare
            self.compare = compare
            self.never = never
            self.script = script
        }
    }
}
