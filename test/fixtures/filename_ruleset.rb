rule 'MY100', 'Document has a filename' do
  check do |doc|
    doc.filename.nil? ? [] : [1]
  end
end

rule 'MY101', 'File next to the document is missing' do
  check do |doc|
    next [1] unless doc.filename

    File.exist?(doc.filename.sub(/\.md\z/, '.png')) ? [] : [1]
  end
end
