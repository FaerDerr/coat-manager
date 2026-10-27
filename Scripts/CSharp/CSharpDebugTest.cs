using Godot;
using System;
using SharpCompress.Archives;
using SharpCompress.Archives.Zip;
using SharpCompress.Common;
using SharpCompress.Readers;
using SharpCompress.Writers;
using SharpCompress.Writers.Zip;

// string baseDir = Path.Combine(Path.GetTempPath(), "SharpCompressDemo");
// string sampleDir = Path.Combine(baseDir, "SampleFiles");

public partial class CSharpDebugTest : Node
{
    [Export]
    public string zipath;

    public override void _Ready()
    {   
        using(var archive = ArchiveFactory.OpenArchive("Files/temp0")){
            foreach (var entry in archive.Entries)
            {
                GD.Print(entry.Key);
            }
        }
        UnpackArchive("Files/temp0","Files");
    }

    void UnpackArchive(string filepath, string dirpath)
    {
        using (var archive = ArchiveFactory.OpenArchive(filepath, ReaderOptions.ForFilePath)){
            archive.WriteToDirectory(
                dirpath,
                new ExtractionOptions{
                    ExtractFullPath = true,
                    Overwrite = true,
                    BufferSize = 131072,
                    CheckCrc = true, // Default: validate payload checksums when available
                }
            );
        }

    }

}
