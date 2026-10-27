using Godot;
using System;
using System.IO;
using System.Linq;
// using Xunit;
using System.Collections.Generic;
using SharpCompress.Archives;
using SharpCompress.Archives.Zip;
using SharpCompress.Common;
using SharpCompress.Readers;
using SharpCompress.Writers;
using SharpCompress.Writers.Zip;

// string baseDir = Path.Combine(Path.GetTempPath(), "SharpCompressDemo");
// string sampleDir = Path.Combine(baseDir, "SampleFiles");

// [Signal]
// public delegate void UnpackingDone;

public partial class Uncompressor : Node
{

    String[] UnpackArchive(string filepath, string dirpath)
    {
        List<string> entries = new List<string>();

        GD.Print("Start decompression");
        GD.Print(filepath);
        using (var archive = ArchiveFactory.OpenArchive(filepath, ReaderOptions.ForFilePath)){
            
            foreach (var entry in archive.Entries.Where(entry => !entry.IsDirectory))
                {
                    GD.Print($"{entry.Key}: {entry.Size} bytes");
                    entries.Add(entry.Key);
                };
            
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
        String[] str = entries.ToArray();
        GD.Print("decompression done");
        return str;
    }

}
