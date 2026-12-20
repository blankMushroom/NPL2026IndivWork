io.write("Source file path: ")
local sourcePath = io.read("*l")
io.write("Destination file path: ")
local destinationPath = io.read("*l")

local source, sourceError = io.open(sourcePath, "rb")
if not source then
    io.stderr:write("Cannot open source file: " .. tostring(sourceError) .. "\n")
    os.exit(1)
end

local contents = source:read("*a")
source:close()

local destination, destinationError = io.open(destinationPath, "wb")
if not destination then
    io.stderr:write("Cannot create destination file: " .. tostring(destinationError) .. "\n")
    os.exit(1)
end

destination:write(contents)
destination:close()
print("File copied successfully.")
