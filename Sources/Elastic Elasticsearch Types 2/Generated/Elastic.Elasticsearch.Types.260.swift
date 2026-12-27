public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PluginStats: Hashable, Sendable, JSON.Coded {
        public var classname: String
        public var description: String
        public var elasticsearchVersion: String
        public var extendedPlugins: [String]
        public var hasNativeController: Bool
        public var javaVersion: String
        public var name: String
        public var version: String
        public var licensed: Bool
        public var nativeControllerEnabledSettings: [String]

        public init(
            classname: String,
            description: String,
            elasticsearchVersion: String,
            extendedPlugins: [String],
            hasNativeController: Bool,
            javaVersion: String,
            name: String,
            version: String,
            licensed: Bool,
            nativeControllerEnabledSettings: [String]
        ) {
            self.classname = classname
            self.description = description
            self.elasticsearchVersion = elasticsearchVersion
            self.extendedPlugins = extendedPlugins
            self.hasNativeController = hasNativeController
            self.javaVersion = javaVersion
            self.name = name
            self.version = version
            self.licensed = licensed
            self.nativeControllerEnabledSettings = nativeControllerEnabledSettings
        }
    }
}
