class ExportOptions {
  const ExportOptions({
    required this.projectName,
    required this.projectPath,
    required this.outputDirectory,
    required this.fileName,
    this.includeBehaviorPack = true,
    this.includeResourcePack = true,
    this.validateManifests = true,
    this.openFolderAfterExport = true,
    this.behaviorPackPath,
    this.resourcePackPath,
  });

  final String projectName;
  final String projectPath;
  final String outputDirectory;
  final String fileName;

  final bool includeBehaviorPack;
  final bool includeResourcePack;
  final bool validateManifests;
  final bool openFolderAfterExport;

  final String? behaviorPackPath;
  final String? resourcePackPath;
}
