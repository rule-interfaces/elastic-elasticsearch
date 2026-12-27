public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisPathHierarchyTokenizer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisPathHierarchyTokenizer.TypeValue
        public var version: String?
        public var bufferSize: Elastic.Elasticsearch.Stringifiedinteger?
        public var delimiter: String?
        public var replacement: String?
        public var reverse: Elastic.Elasticsearch.Stringifiedboolean?
        public var skip: Elastic.Elasticsearch.Stringifiedinteger?

        public init(
            version: String? = nil,
            bufferSize: Elastic.Elasticsearch.Stringifiedinteger? = nil,
            delimiter: String? = nil,
            replacement: String? = nil,
            reverse: Elastic.Elasticsearch.Stringifiedboolean? = nil,
            skip: Elastic.Elasticsearch.Stringifiedinteger? = nil
        ) {
            self.version = version
            self.bufferSize = bufferSize
            self.delimiter = delimiter
            self.replacement = replacement
            self.reverse = reverse
            self.skip = skip
            self.type = .pathHierarchy
        }

        private init(
            type: Elastic.Elasticsearch.AnalysisPathHierarchyTokenizer.TypeValue,
            version: String?,
            bufferSize: Elastic.Elasticsearch.Stringifiedinteger?,
            delimiter: String?,
            replacement: String?,
            reverse: Elastic.Elasticsearch.Stringifiedboolean?,
            skip: Elastic.Elasticsearch.Stringifiedinteger?
        ) {
            self.type = type
            self.version = version
            self.bufferSize = bufferSize
            self.delimiter = delimiter
            self.replacement = replacement
            self.reverse = reverse
            self.skip = skip
        }
    }
}

extension Elastic.Elasticsearch.AnalysisPathHierarchyTokenizer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisPathHierarchyTokenizer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pathHierarchy = "path_hierarchy"
    }
}
