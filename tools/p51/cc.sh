cd /tmp/p51; export JAVA_TOOL_OPTIONS=; rm -rf out; mkdir out
python3 prep.py; python3 mkshim.py; mkdir -p Rstub/com/techno/technoui/p51; python3 genR.py
javac -nowarn -Xmaxerrs 3000 -source 8 -target 8 -bootclasspath /tmp/s/tools/android25.jar -d out -sourcepath /tmp/s/stubs -classpath /tmp/p51/app.jar -implicit:none $(find gen shim host Rstub -name "*.java") 2> err.txt; grep -c "error:" err.txt || true
