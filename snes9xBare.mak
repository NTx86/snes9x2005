# Microsoft Developer Studio Generated NMAKE File, Format Version 41001
# ** DO NOT EDIT **

# TARGTYPE "Win32 (x86) Console Application" 0x0103
# TARGTYPE "Win32 (PPC) Console Application" 0x0703

!IF "$(CFG)" == ""
CFG=snes9xBare - Win32 (PPC) Debug
!MESSAGE No configuration specified.  Defaulting to snes9xBare - Win32 (PPC)\
 Debug.
!ENDIF 

!IF "$(CFG)" != "snes9xBare - Win32 Release" && "$(CFG)" !=\
 "snes9xBare - Win32 Debug" && "$(CFG)" != "snes9xBare - Win32 (PPC) Debug" &&\
 "$(CFG)" != "snes9xBare - Win32 (PPC) ReleasePPC"
!MESSAGE Invalid configuration "$(CFG)" specified.
!MESSAGE You can specify a configuration when running NMAKE on this makefile
!MESSAGE by defining the macro CFG on the command line.  For example:
!MESSAGE 
!MESSAGE NMAKE /f "snes9xBare.mak" CFG="snes9xBare - Win32 (PPC) Debug"
!MESSAGE 
!MESSAGE Possible choices for configuration are:
!MESSAGE 
!MESSAGE "snes9xBare - Win32 Release" (based on\
 "Win32 (x86) Console Application")
!MESSAGE "snes9xBare - Win32 Debug" (based on\
 "Win32 (x86) Console Application")
!MESSAGE "snes9xBare - Win32 (PPC) Debug" (based on\
 "Win32 (PPC) Console Application")
!MESSAGE "snes9xBare - Win32 (PPC) ReleasePPC" (based on\
 "Win32 (PPC) Console Application")
!MESSAGE 
!ERROR An invalid configuration is specified.
!ENDIF 

!IF "$(OS)" == "Windows_NT"
NULL=
!ELSE 
NULL=nul
!ENDIF 
################################################################################
# Begin Project

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

# PROP BASE Use_MFC 0
# PROP BASE Use_Debug_Libraries 0
# PROP BASE Output_Dir "Release"
# PROP BASE Intermediate_Dir "Release"
# PROP BASE Target_Dir ""
# PROP Use_MFC 0
# PROP Use_Debug_Libraries 0
# PROP Output_Dir "Release"
# PROP Intermediate_Dir "Release"
# PROP Target_Dir ""
OUTDIR=.\Release
INTDIR=.\Release

ALL :  "$(OUTDIR)\snes9xBare.exe"

"$(OUTDIR)" :
    if not exist "$(OUTDIR)/$(NULL)" mkdir "$(OUTDIR)"

CPP=cl.exe
# ADD BASE CPP /nologo /W3 /GX /O2 /D "WIN32" /D "NDEBUG" /D "_CONSOLE" /YX /c
# ADD CPP /nologo /W3 /GX /O2 /D "WIN32" /D "NDEBUG" /D "_CONSOLE" /YX /c
CPP_PROJ=/nologo /ML /W3 /GX /O2 /D "WIN32" /D "NDEBUG" /D "_CONSOLE"\
 /Fp"$(INTDIR)/snes9xBare.pch" /YX /Fo"$(INTDIR)/" /c 
CPP_OBJS=.\Release/
CPP_SBRS=.\.

.c{$(CPP_OBJS)}.obj:
   $(CPP) $(CPP_PROJ) $<  

.cpp{$(CPP_OBJS)}.obj:
   $(CPP) $(CPP_PROJ) $<  

.cxx{$(CPP_OBJS)}.obj:
   $(CPP) $(CPP_PROJ) $<  

.c{$(CPP_SBRS)}.sbr:
   $(CPP) $(CPP_PROJ) $<  

.cpp{$(CPP_SBRS)}.sbr:
   $(CPP) $(CPP_PROJ) $<  

.cxx{$(CPP_SBRS)}.sbr:
   $(CPP) $(CPP_PROJ) $<  

BSC32=bscmake.exe
# ADD BASE BSC32 /nologo
# ADD BSC32 /nologo
BSC32_FLAGS=/nologo /o"$(OUTDIR)/snes9xBare.bsc" 
BSC32_SBRS= \
	
LINK32=link.exe
# ADD BASE LINK32 kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib /nologo /subsystem:console /machine:I386
# ADD LINK32 kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib /nologo /subsystem:console /machine:I386
LINK32_FLAGS=kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib\
 advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib\
 odbccp32.lib /nologo /subsystem:console /incremental:no\
 /pdb:"$(OUTDIR)/snes9xBare.pdb" /machine:I386 /out:"$(OUTDIR)/snes9xBare.exe" 
LINK32_OBJS= \
	"$(INTDIR)\apu.obj" \
	"$(INTDIR)\apu_blargg.obj" \
	"$(INTDIR)\c4.obj" \
	"$(INTDIR)\c4emu.obj" \
	"$(INTDIR)\cheats.obj" \
	"$(INTDIR)\cheats2.obj" \
	"$(INTDIR)\clip.obj" \
	"$(INTDIR)\cpu.obj" \
	"$(INTDIR)\cpuexec.obj" \
	"$(INTDIR)\cpuops.obj" \
	"$(INTDIR)\data.obj" \
	"$(INTDIR)\dma.obj" \
	"$(INTDIR)\dsp1.obj" \
	"$(INTDIR)\fxemu.obj" \
	"$(INTDIR)\fxinst.obj" \
	"$(INTDIR)\getset.obj" \
	"$(INTDIR)\gfx.obj" \
	"$(INTDIR)\globals.obj" \
	"$(INTDIR)\memmap.obj" \
	"$(INTDIR)\obc1.obj" \
	"$(INTDIR)\ppu.obj" \
	"$(INTDIR)\sa1.obj" \
	"$(INTDIR)\sa1cpu.obj" \
	"$(INTDIR)\sdd1.obj" \
	"$(INTDIR)\sdd1emu.obj" \
	"$(INTDIR)\seta.obj" \
	"$(INTDIR)\seta010.obj" \
	"$(INTDIR)\seta011.obj" \
	"$(INTDIR)\seta018.obj" \
	"$(INTDIR)\soundux.obj" \
	"$(INTDIR)\spc700.obj" \
	"$(INTDIR)\spc7110.obj" \
	"$(INTDIR)\spc7110dec.obj" \
	"$(INTDIR)\srtc.obj" \
	"$(INTDIR)\tile.obj" \
	"$(INTDIR)\win32main.obj"

"$(OUTDIR)\snes9xBare.exe" : "$(OUTDIR)" $(DEF_FILE) $(LINK32_OBJS)
    $(LINK32) @<<
  $(LINK32_FLAGS) $(LINK32_OBJS)
<<

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

# PROP BASE Use_MFC 0
# PROP BASE Use_Debug_Libraries 1
# PROP BASE Output_Dir "Debug"
# PROP BASE Intermediate_Dir "Debug"
# PROP BASE Target_Dir ""
# PROP Use_MFC 0
# PROP Use_Debug_Libraries 1
# PROP Output_Dir "Debug"
# PROP Intermediate_Dir "Debug"
# PROP Target_Dir ""
OUTDIR=.\Debug
INTDIR=.\Debug

ALL :  "$(OUTDIR)\snes9xBare.exe"

"$(OUTDIR)" :
    if not exist "$(OUTDIR)/$(NULL)" mkdir "$(OUTDIR)"

CPP=cl.exe
# ADD BASE CPP /nologo /W3 /Gm /GX /Zi /Od /D "WIN32" /D "_DEBUG" /D "_CONSOLE" /YX /c
# ADD CPP /nologo /W3 /Gm /GX /Zi /Od /D "WIN32" /D "_DEBUG" /D "_CONSOLE" /YX /c
CPP_PROJ=/nologo /MLd /W3 /Gm /GX /Zi /Od /D "WIN32" /D "_DEBUG" /D "_CONSOLE"\
 /Fp"$(INTDIR)/snes9xBare.pch" /YX /Fo"$(INTDIR)/" /Fd"$(INTDIR)/" /c 
CPP_OBJS=.\Debug/
CPP_SBRS=.\.

.c{$(CPP_OBJS)}.obj:
   $(CPP) $(CPP_PROJ) $<  

.cpp{$(CPP_OBJS)}.obj:
   $(CPP) $(CPP_PROJ) $<  

.cxx{$(CPP_OBJS)}.obj:
   $(CPP) $(CPP_PROJ) $<  

.c{$(CPP_SBRS)}.sbr:
   $(CPP) $(CPP_PROJ) $<  

.cpp{$(CPP_SBRS)}.sbr:
   $(CPP) $(CPP_PROJ) $<  

.cxx{$(CPP_SBRS)}.sbr:
   $(CPP) $(CPP_PROJ) $<  

BSC32=bscmake.exe
# ADD BASE BSC32 /nologo
# ADD BSC32 /nologo
BSC32_FLAGS=/nologo /o"$(OUTDIR)/snes9xBare.bsc" 
BSC32_SBRS= \
	
LINK32=link.exe
# ADD BASE LINK32 kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib /nologo /subsystem:console /debug /machine:I386
# ADD LINK32 kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib /nologo /subsystem:console /debug /machine:I386
LINK32_FLAGS=kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib\
 advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib\
 odbccp32.lib /nologo /subsystem:console /incremental:yes\
 /pdb:"$(OUTDIR)/snes9xBare.pdb" /debug /machine:I386\
 /out:"$(OUTDIR)/snes9xBare.exe" 
LINK32_OBJS= \
	"$(INTDIR)\apu.obj" \
	"$(INTDIR)\apu_blargg.obj" \
	"$(INTDIR)\c4.obj" \
	"$(INTDIR)\c4emu.obj" \
	"$(INTDIR)\cheats.obj" \
	"$(INTDIR)\cheats2.obj" \
	"$(INTDIR)\clip.obj" \
	"$(INTDIR)\cpu.obj" \
	"$(INTDIR)\cpuexec.obj" \
	"$(INTDIR)\cpuops.obj" \
	"$(INTDIR)\data.obj" \
	"$(INTDIR)\dma.obj" \
	"$(INTDIR)\dsp1.obj" \
	"$(INTDIR)\fxemu.obj" \
	"$(INTDIR)\fxinst.obj" \
	"$(INTDIR)\getset.obj" \
	"$(INTDIR)\gfx.obj" \
	"$(INTDIR)\globals.obj" \
	"$(INTDIR)\memmap.obj" \
	"$(INTDIR)\obc1.obj" \
	"$(INTDIR)\ppu.obj" \
	"$(INTDIR)\sa1.obj" \
	"$(INTDIR)\sa1cpu.obj" \
	"$(INTDIR)\sdd1.obj" \
	"$(INTDIR)\sdd1emu.obj" \
	"$(INTDIR)\seta.obj" \
	"$(INTDIR)\seta010.obj" \
	"$(INTDIR)\seta011.obj" \
	"$(INTDIR)\seta018.obj" \
	"$(INTDIR)\soundux.obj" \
	"$(INTDIR)\spc700.obj" \
	"$(INTDIR)\spc7110.obj" \
	"$(INTDIR)\spc7110dec.obj" \
	"$(INTDIR)\srtc.obj" \
	"$(INTDIR)\tile.obj" \
	"$(INTDIR)\win32main.obj"

"$(OUTDIR)\snes9xBare.exe" : "$(OUTDIR)" $(DEF_FILE) $(LINK32_OBJS)
    $(LINK32) @<<
  $(LINK32_FLAGS) $(LINK32_OBJS)
<<

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

# PROP BASE Use_MFC 0
# PROP BASE Use_Debug_Libraries 1
# PROP BASE Output_Dir "snes9xBa"
# PROP BASE Intermediate_Dir "snes9xBa"
# PROP BASE Target_Dir ""
# PROP Use_MFC 0
# PROP Use_Debug_Libraries 1
# PROP Output_Dir "snes9xBa"
# PROP Intermediate_Dir "snes9xBa"
# PROP Target_Dir ""
OUTDIR=.\snes9xBa
INTDIR=.\snes9xBa

ALL : "$(OUTDIR)\snes9xBare.exe"

CLEAN : 
	-@erase "$(INTDIR)\apu.obj"
	-@erase "$(INTDIR)\apu_blargg.obj"
	-@erase "$(INTDIR)\c4.obj"
	-@erase "$(INTDIR)\c4emu.obj"
	-@erase "$(INTDIR)\cheats.obj"
	-@erase "$(INTDIR)\cheats2.obj"
	-@erase "$(INTDIR)\clip.obj"
	-@erase "$(INTDIR)\cpu.obj"
	-@erase "$(INTDIR)\cpuexec.obj"
	-@erase "$(INTDIR)\cpuops.obj"
	-@erase "$(INTDIR)\data.obj"
	-@erase "$(INTDIR)\dma.obj"
	-@erase "$(INTDIR)\dsp1.obj"
	-@erase "$(INTDIR)\fxemu.obj"
	-@erase "$(INTDIR)\fxinst.obj"
	-@erase "$(INTDIR)\getset.obj"
	-@erase "$(INTDIR)\gfx.obj"
	-@erase "$(INTDIR)\globals.obj"
	-@erase "$(INTDIR)\memmap.obj"
	-@erase "$(INTDIR)\obc1.obj"
	-@erase "$(INTDIR)\ppu.obj"
	-@erase "$(INTDIR)\sa1.obj"
	-@erase "$(INTDIR)\sa1cpu.obj"
	-@erase "$(INTDIR)\sdd1.obj"
	-@erase "$(INTDIR)\sdd1emu.obj"
	-@erase "$(INTDIR)\seta.obj"
	-@erase "$(INTDIR)\seta010.obj"
	-@erase "$(INTDIR)\seta011.obj"
	-@erase "$(INTDIR)\seta018.obj"
	-@erase "$(INTDIR)\soundux.obj"
	-@erase "$(INTDIR)\spc700.obj"
	-@erase "$(INTDIR)\spc7110.obj"
	-@erase "$(INTDIR)\spc7110dec.obj"
	-@erase "$(INTDIR)\srtc.obj"
	-@erase "$(INTDIR)\tile.obj"
	-@erase "$(INTDIR)\vc40.pdb"
	-@erase "$(INTDIR)\win32main.obj"
	-@erase "$(OUTDIR)\snes9xBare.exe"
	-@erase "$(OUTDIR)\snes9xBare.pdb"

"$(OUTDIR)" :
    if not exist "$(OUTDIR)/$(NULL)" mkdir "$(OUTDIR)"

CPP=cl.exe
# ADD BASE CPP /nologo /W3 /GX /Zi /Od /D "WIN32" /D "_DEBUG" /D "_CONSOLE" /YX /c
# ADD CPP /nologo /W3 /GX /Zi /Od /D "WIN32" /D "_DEBUG" /D "_CONSOLE" /D "USE_BLARGG_APU" /YX /c
CPP_PROJ=/nologo /MLd /W3 /GX /Zi /Od /D "WIN32" /D "_DEBUG" /D "_CONSOLE" /D\
 "USE_BLARGG_APU" /Fp"$(INTDIR)/snes9xBare.pch" /YX /Fo"$(INTDIR)/"\
 /Fd"$(INTDIR)/" /c 
CPP_OBJS=.\snes9xBa/
CPP_SBRS=.\.

.c{$(CPP_OBJS)}.obj:
   $(CPP) $(CPP_PROJ) $<  

.cpp{$(CPP_OBJS)}.obj:
   $(CPP) $(CPP_PROJ) $<  

.cxx{$(CPP_OBJS)}.obj:
   $(CPP) $(CPP_PROJ) $<  

.c{$(CPP_SBRS)}.sbr:
   $(CPP) $(CPP_PROJ) $<  

.cpp{$(CPP_SBRS)}.sbr:
   $(CPP) $(CPP_PROJ) $<  

.cxx{$(CPP_SBRS)}.sbr:
   $(CPP) $(CPP_PROJ) $<  

RSC=rc.exe
# ADD BASE RSC /l 0x409 /d "_DEBUG"
# ADD RSC /l 0x409 /d "_DEBUG"
BSC32=bscmake.exe
# ADD BASE BSC32 /nologo
# ADD BSC32 /nologo
BSC32_FLAGS=/nologo /o"$(OUTDIR)/snes9xBare.bsc" 
BSC32_SBRS= \
	
LINK32=link.exe
# ADD BASE LINK32 kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib /nologo /subsystem:console /debug /machine:PPC
# ADD LINK32 kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib /nologo /subsystem:console /debug /machine:PPC
LINK32_FLAGS=kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib\
 advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib\
 odbccp32.lib /nologo /subsystem:console /pdb:"$(OUTDIR)/snes9xBare.pdb" /debug\
 /machine:PPC /out:"$(OUTDIR)/snes9xBare.exe" 
LINK32_OBJS= \
	"$(INTDIR)\apu.obj" \
	"$(INTDIR)\apu_blargg.obj" \
	"$(INTDIR)\c4.obj" \
	"$(INTDIR)\c4emu.obj" \
	"$(INTDIR)\cheats.obj" \
	"$(INTDIR)\cheats2.obj" \
	"$(INTDIR)\clip.obj" \
	"$(INTDIR)\cpu.obj" \
	"$(INTDIR)\cpuexec.obj" \
	"$(INTDIR)\cpuops.obj" \
	"$(INTDIR)\data.obj" \
	"$(INTDIR)\dma.obj" \
	"$(INTDIR)\dsp1.obj" \
	"$(INTDIR)\fxemu.obj" \
	"$(INTDIR)\fxinst.obj" \
	"$(INTDIR)\getset.obj" \
	"$(INTDIR)\gfx.obj" \
	"$(INTDIR)\globals.obj" \
	"$(INTDIR)\memmap.obj" \
	"$(INTDIR)\obc1.obj" \
	"$(INTDIR)\ppu.obj" \
	"$(INTDIR)\sa1.obj" \
	"$(INTDIR)\sa1cpu.obj" \
	"$(INTDIR)\sdd1.obj" \
	"$(INTDIR)\sdd1emu.obj" \
	"$(INTDIR)\seta.obj" \
	"$(INTDIR)\seta010.obj" \
	"$(INTDIR)\seta011.obj" \
	"$(INTDIR)\seta018.obj" \
	"$(INTDIR)\soundux.obj" \
	"$(INTDIR)\spc700.obj" \
	"$(INTDIR)\spc7110.obj" \
	"$(INTDIR)\spc7110dec.obj" \
	"$(INTDIR)\srtc.obj" \
	"$(INTDIR)\tile.obj" \
	"$(INTDIR)\win32main.obj"

"$(OUTDIR)\snes9xBare.exe" : "$(OUTDIR)" $(DEF_FILE) $(LINK32_OBJS)
    $(LINK32) @<<
  $(LINK32_FLAGS) $(LINK32_OBJS)
<<

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

# PROP BASE Use_MFC 0
# PROP BASE Use_Debug_Libraries 0
# PROP BASE Output_Dir "snes9xB0"
# PROP BASE Intermediate_Dir "snes9xB0"
# PROP BASE Target_Dir ""
# PROP Use_MFC 0
# PROP Use_Debug_Libraries 0
# PROP Output_Dir "snes9xB0"
# PROP Intermediate_Dir "snes9xB0"
# PROP Target_Dir ""
OUTDIR=.\snes9xB0
INTDIR=.\snes9xB0

ALL : "$(OUTDIR)\snes9xBare.exe"

CLEAN : 
	-@erase "$(INTDIR)\apu.obj"
	-@erase "$(INTDIR)\apu_blargg.obj"
	-@erase "$(INTDIR)\c4.obj"
	-@erase "$(INTDIR)\c4emu.obj"
	-@erase "$(INTDIR)\cheats.obj"
	-@erase "$(INTDIR)\cheats2.obj"
	-@erase "$(INTDIR)\clip.obj"
	-@erase "$(INTDIR)\cpu.obj"
	-@erase "$(INTDIR)\cpuexec.obj"
	-@erase "$(INTDIR)\cpuops.obj"
	-@erase "$(INTDIR)\data.obj"
	-@erase "$(INTDIR)\dma.obj"
	-@erase "$(INTDIR)\dsp1.obj"
	-@erase "$(INTDIR)\fxemu.obj"
	-@erase "$(INTDIR)\fxinst.obj"
	-@erase "$(INTDIR)\getset.obj"
	-@erase "$(INTDIR)\gfx.obj"
	-@erase "$(INTDIR)\globals.obj"
	-@erase "$(INTDIR)\memmap.obj"
	-@erase "$(INTDIR)\obc1.obj"
	-@erase "$(INTDIR)\ppu.obj"
	-@erase "$(INTDIR)\sa1.obj"
	-@erase "$(INTDIR)\sa1cpu.obj"
	-@erase "$(INTDIR)\sdd1.obj"
	-@erase "$(INTDIR)\sdd1emu.obj"
	-@erase "$(INTDIR)\seta.obj"
	-@erase "$(INTDIR)\seta010.obj"
	-@erase "$(INTDIR)\seta011.obj"
	-@erase "$(INTDIR)\seta018.obj"
	-@erase "$(INTDIR)\soundux.obj"
	-@erase "$(INTDIR)\spc700.obj"
	-@erase "$(INTDIR)\spc7110.obj"
	-@erase "$(INTDIR)\spc7110dec.obj"
	-@erase "$(INTDIR)\srtc.obj"
	-@erase "$(INTDIR)\tile.obj"
	-@erase "$(INTDIR)\win32main.obj"
	-@erase "$(OUTDIR)\snes9xBare.exe"

"$(OUTDIR)" :
    if not exist "$(OUTDIR)/$(NULL)" mkdir "$(OUTDIR)"

CPP=cl.exe
# ADD BASE CPP /nologo /W3 /GX /O2 /D "WIN32" /D "NDEBUG" /D "_CONSOLE" /YX /c
# ADD CPP /nologo /W3 /GX /O2 /D "WIN32" /D "NDEBUG" /D "_CONSOLE" /D "USE_BLARGG_APU" /YX /c
CPP_PROJ=/nologo /ML /W3 /GX /O2 /D "WIN32" /D "NDEBUG" /D "_CONSOLE" /D\
 "USE_BLARGG_APU" /Fp"$(INTDIR)/snes9xBare.pch" /YX /Fo"$(INTDIR)/" /c 
CPP_OBJS=.\snes9xB0/
CPP_SBRS=.\.

.c{$(CPP_OBJS)}.obj:
   $(CPP) $(CPP_PROJ) $<  

.cpp{$(CPP_OBJS)}.obj:
   $(CPP) $(CPP_PROJ) $<  

.cxx{$(CPP_OBJS)}.obj:
   $(CPP) $(CPP_PROJ) $<  

.c{$(CPP_SBRS)}.sbr:
   $(CPP) $(CPP_PROJ) $<  

.cpp{$(CPP_SBRS)}.sbr:
   $(CPP) $(CPP_PROJ) $<  

.cxx{$(CPP_SBRS)}.sbr:
   $(CPP) $(CPP_PROJ) $<  

RSC=rc.exe
# ADD BASE RSC /l 0x409 /d "NDEBUG"
# ADD RSC /l 0x409 /d "NDEBUG"
BSC32=bscmake.exe
# ADD BASE BSC32 /nologo
# ADD BSC32 /nologo
BSC32_FLAGS=/nologo /o"$(OUTDIR)/snes9xBare.bsc" 
BSC32_SBRS= \
	
LINK32=link.exe
# ADD BASE LINK32 kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib /nologo /subsystem:console /machine:PPC
# ADD LINK32 kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib /nologo /subsystem:console /machine:PPC
LINK32_FLAGS=kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib\
 advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib\
 odbccp32.lib /nologo /subsystem:console /pdb:"$(OUTDIR)/snes9xBare.pdb"\
 /machine:PPC /out:"$(OUTDIR)/snes9xBare.exe" 
LINK32_OBJS= \
	"$(INTDIR)\apu.obj" \
	"$(INTDIR)\apu_blargg.obj" \
	"$(INTDIR)\c4.obj" \
	"$(INTDIR)\c4emu.obj" \
	"$(INTDIR)\cheats.obj" \
	"$(INTDIR)\cheats2.obj" \
	"$(INTDIR)\clip.obj" \
	"$(INTDIR)\cpu.obj" \
	"$(INTDIR)\cpuexec.obj" \
	"$(INTDIR)\cpuops.obj" \
	"$(INTDIR)\data.obj" \
	"$(INTDIR)\dma.obj" \
	"$(INTDIR)\dsp1.obj" \
	"$(INTDIR)\fxemu.obj" \
	"$(INTDIR)\fxinst.obj" \
	"$(INTDIR)\getset.obj" \
	"$(INTDIR)\gfx.obj" \
	"$(INTDIR)\globals.obj" \
	"$(INTDIR)\memmap.obj" \
	"$(INTDIR)\obc1.obj" \
	"$(INTDIR)\ppu.obj" \
	"$(INTDIR)\sa1.obj" \
	"$(INTDIR)\sa1cpu.obj" \
	"$(INTDIR)\sdd1.obj" \
	"$(INTDIR)\sdd1emu.obj" \
	"$(INTDIR)\seta.obj" \
	"$(INTDIR)\seta010.obj" \
	"$(INTDIR)\seta011.obj" \
	"$(INTDIR)\seta018.obj" \
	"$(INTDIR)\soundux.obj" \
	"$(INTDIR)\spc700.obj" \
	"$(INTDIR)\spc7110.obj" \
	"$(INTDIR)\spc7110dec.obj" \
	"$(INTDIR)\srtc.obj" \
	"$(INTDIR)\tile.obj" \
	"$(INTDIR)\win32main.obj"

"$(OUTDIR)\snes9xBare.exe" : "$(OUTDIR)" $(DEF_FILE) $(LINK32_OBJS)
    $(LINK32) @<<
  $(LINK32_FLAGS) $(LINK32_OBJS)
<<

!ENDIF 

################################################################################
# Begin Target

# Name "snes9xBare - Win32 Release"
# Name "snes9xBare - Win32 Debug"
# Name "snes9xBare - Win32 (PPC) Debug"
# Name "snes9xBare - Win32 (PPC) ReleasePPC"

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

################################################################################
# Begin Source File

SOURCE=.\source\65c816.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\apu.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\apu.obj" : $(SOURCE) $(DEP_CPP_APU_C) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_APU_C=\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\apumem.h"\
	".\source\cpuexec.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\snes9x.h"\
	".\source\soundux.h"\
	".\source\spc700.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_APU_C=\
	".\copyright"\
	

"$(INTDIR)\apu.obj" : $(SOURCE) $(DEP_CPP_APU_C) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_APU_C=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\apumem.h"\
	".\source\cpuexec.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\snes9x.h"\
	".\source\soundux.h"\
	".\source\spc700.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\apu.obj" : $(SOURCE) $(DEP_CPP_APU_C) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_APU_C=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\apumem.h"\
	".\source\cpuexec.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\snes9x.h"\
	".\source\soundux.h"\
	".\source\spc700.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\apu.obj" : $(SOURCE) $(DEP_CPP_APU_C) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\apu.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\apu_blargg.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\apu_blargg.obj" : $(SOURCE) $(DEP_CPP_APU_B) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_APU_B=\
	".\source\65c816.h"\
	".\source\apu_blargg.h"\
	".\source\blargg_endian.h"\
	".\source\display.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_APU_B=\
	".\copyright"\
	

"$(INTDIR)\apu_blargg.obj" : $(SOURCE) $(DEP_CPP_APU_B) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_APU_B=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\apu_blargg.h"\
	".\source\blargg_endian.h"\
	".\source\display.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\apu_blargg.obj" : $(SOURCE) $(DEP_CPP_APU_B) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_APU_B=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\apu_blargg.h"\
	".\source\blargg_endian.h"\
	".\source\display.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\apu_blargg.obj" : $(SOURCE) $(DEP_CPP_APU_B) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\apu_blargg.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\apumem.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\blargg_endian.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\c4.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\c4.obj" : $(SOURCE) $(DEP_CPP_C4_C4) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_C4_C4=\
	".\source\c4.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_C4_C4=\
	".\copyright"\
	

"$(INTDIR)\c4.obj" : $(SOURCE) $(DEP_CPP_C4_C4) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_C4_C4=\
	".\copyright"\
	".\source\c4.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\c4.obj" : $(SOURCE) $(DEP_CPP_C4_C4) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_C4_C4=\
	".\copyright"\
	".\source\c4.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\c4.obj" : $(SOURCE) $(DEP_CPP_C4_C4) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\c4.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\c4emu.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\c4emu.obj" : $(SOURCE) $(DEP_CPP_C4EMU) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_C4EMU=\
	".\source\65c816.h"\
	".\source\c4.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sar.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_C4EMU=\
	".\copyright"\
	

"$(INTDIR)\c4emu.obj" : $(SOURCE) $(DEP_CPP_C4EMU) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_C4EMU=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\c4.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sar.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\c4emu.obj" : $(SOURCE) $(DEP_CPP_C4EMU) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_C4EMU=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\c4.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sar.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\c4emu.obj" : $(SOURCE) $(DEP_CPP_C4EMU) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\cheats.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\cheats.obj" : $(SOURCE) $(DEP_CPP_CHEAT) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_CHEAT=\
	".\source\65c816.h"\
	".\source\cheats.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_CHEAT=\
	".\copyright"\
	

"$(INTDIR)\cheats.obj" : $(SOURCE) $(DEP_CPP_CHEAT) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_CHEAT=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\cheats.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\cheats.obj" : $(SOURCE) $(DEP_CPP_CHEAT) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_CHEAT=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\cheats.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\cheats.obj" : $(SOURCE) $(DEP_CPP_CHEAT) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\cheats.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\cheats2.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\cheats2.obj" : $(SOURCE) $(DEP_CPP_CHEATS) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_CHEATS=\
	".\source\65c816.h"\
	".\source\cheats.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_CHEATS=\
	".\copyright"\
	

"$(INTDIR)\cheats2.obj" : $(SOURCE) $(DEP_CPP_CHEATS) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_CHEATS=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\cheats.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\cheats2.obj" : $(SOURCE) $(DEP_CPP_CHEATS) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_CHEATS=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\cheats.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\cheats2.obj" : $(SOURCE) $(DEP_CPP_CHEATS) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\clip.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\clip.obj" : $(SOURCE) $(DEP_CPP_CLIP_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_CLIP_=\
	".\source\65c816.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_CLIP_=\
	".\copyright"\
	

"$(INTDIR)\clip.obj" : $(SOURCE) $(DEP_CPP_CLIP_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_CLIP_=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\clip.obj" : $(SOURCE) $(DEP_CPP_CLIP_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_CLIP_=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\clip.obj" : $(SOURCE) $(DEP_CPP_CLIP_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\cpu.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\cpu.obj" : $(SOURCE) $(DEP_CPP_CPU_C) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_CPU_C=\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cheats.h"\
	".\source\cpuexec.h"\
	".\source\dma.h"\
	".\source\dsp1.h"\
	".\source\fxemu.h"\
	".\source\memmap.h"\
	".\source\obc1.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\sdd1.h"\
	".\source\snes9x.h"\
	".\source\spc700.h"\
	".\source\spc7110.h"\
	".\source\srtc.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_CPU_C=\
	".\copyright"\
	

"$(INTDIR)\cpu.obj" : $(SOURCE) $(DEP_CPP_CPU_C) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_CPU_C=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cheats.h"\
	".\source\cpuexec.h"\
	".\source\dma.h"\
	".\source\dsp1.h"\
	".\source\fxemu.h"\
	".\source\memmap.h"\
	".\source\obc1.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\sdd1.h"\
	".\source\snes9x.h"\
	".\source\spc700.h"\
	".\source\spc7110.h"\
	".\source\srtc.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\cpu.obj" : $(SOURCE) $(DEP_CPP_CPU_C) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_CPU_C=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cheats.h"\
	".\source\cpuexec.h"\
	".\source\dma.h"\
	".\source\dsp1.h"\
	".\source\fxemu.h"\
	".\source\memmap.h"\
	".\source\obc1.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\sdd1.h"\
	".\source\snes9x.h"\
	".\source\spc700.h"\
	".\source\spc7110.h"\
	".\source\srtc.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\cpu.obj" : $(SOURCE) $(DEP_CPP_CPU_C) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\cpuaddr.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\cpuexec.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\cpuexec.obj" : $(SOURCE) $(DEP_CPP_CPUEX) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_CPUEX=\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cpuexec.h"\
	".\source\cpuops.h"\
	".\source\dma.h"\
	".\source\fxemu.h"\
	".\source\gfx.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\snes9x.h"\
	".\source\spc700.h"\
	".\source\spc7110.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_CPUEX=\
	".\copyright"\
	

"$(INTDIR)\cpuexec.obj" : $(SOURCE) $(DEP_CPP_CPUEX) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_CPUEX=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cpuexec.h"\
	".\source\cpuops.h"\
	".\source\dma.h"\
	".\source\fxemu.h"\
	".\source\gfx.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\snes9x.h"\
	".\source\spc700.h"\
	".\source\spc7110.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\cpuexec.obj" : $(SOURCE) $(DEP_CPP_CPUEX) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_CPUEX=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cpuexec.h"\
	".\source\cpuops.h"\
	".\source\dma.h"\
	".\source\fxemu.h"\
	".\source\gfx.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\snes9x.h"\
	".\source\spc700.h"\
	".\source\spc7110.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\cpuexec.obj" : $(SOURCE) $(DEP_CPP_CPUEX) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\cpuexec.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\cpumacro.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\cpuops.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\cpuops.obj" : $(SOURCE) $(DEP_CPP_CPUOP) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_CPUOP=\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cpuaddr.h"\
	".\source\cpuexec.h"\
	".\source\cpumacro.h"\
	".\source\cpuops.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\snes9x.h"\
	".\source\spc700.h"\
	".\source\spc7110.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_CPUOP=\
	".\copyright"\
	

"$(INTDIR)\cpuops.obj" : $(SOURCE) $(DEP_CPP_CPUOP) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_CPUOP=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cpuaddr.h"\
	".\source\cpuexec.h"\
	".\source\cpumacro.h"\
	".\source\cpuops.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\snes9x.h"\
	".\source\spc700.h"\
	".\source\spc7110.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\cpuops.obj" : $(SOURCE) $(DEP_CPP_CPUOP) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_CPUOP=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cpuaddr.h"\
	".\source\cpuexec.h"\
	".\source\cpumacro.h"\
	".\source\cpuops.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\snes9x.h"\
	".\source\spc700.h"\
	".\source\spc7110.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\cpuops.obj" : $(SOURCE) $(DEP_CPP_CPUOP) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\cpuops.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\data.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\data.obj" : $(SOURCE) $(DEP_CPP_DATA_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_DATA_=\
	".\source\65c816.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_DATA_=\
	".\copyright"\
	

"$(INTDIR)\data.obj" : $(SOURCE) $(DEP_CPP_DATA_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_DATA_=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\data.obj" : $(SOURCE) $(DEP_CPP_DATA_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_DATA_=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\data.obj" : $(SOURCE) $(DEP_CPP_DATA_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\display.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\dma.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\dma.obj" : $(SOURCE) $(DEP_CPP_DMA_C) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_DMA_C=\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cpuexec.h"\
	".\source\dma.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\sdd1emu.h"\
	".\source\snes9x.h"\
	".\source\spc700.h"\
	".\source\spc7110.h"\
	".\source\spc7110dec.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_DMA_C=\
	".\copyright"\
	

"$(INTDIR)\dma.obj" : $(SOURCE) $(DEP_CPP_DMA_C) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_DMA_C=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cpuexec.h"\
	".\source\dma.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\sdd1emu.h"\
	".\source\snes9x.h"\
	".\source\spc700.h"\
	".\source\spc7110.h"\
	".\source\spc7110dec.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\dma.obj" : $(SOURCE) $(DEP_CPP_DMA_C) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_DMA_C=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cpuexec.h"\
	".\source\dma.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\sdd1emu.h"\
	".\source\snes9x.h"\
	".\source\spc700.h"\
	".\source\spc7110.h"\
	".\source\spc7110dec.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\dma.obj" : $(SOURCE) $(DEP_CPP_DMA_C) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\dma.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\dsp1.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\dsp1.obj" : $(SOURCE) $(DEP_CPP_DSP1_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_DSP1_=\
	".\source\65c816.h"\
	".\source\dsp1.h"\
	".\source\dsp1emu.c"\
	".\source\dsp2emu.c"\
	".\source\dsp4.h"\
	".\source\dsp4emu.c"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_DSP1_=\
	".\copyright"\
	

"$(INTDIR)\dsp1.obj" : $(SOURCE) $(DEP_CPP_DSP1_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_DSP1_=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\dsp1.h"\
	".\source\dsp1emu.c"\
	".\source\dsp2emu.c"\
	".\source\dsp4.h"\
	".\source\dsp4emu.c"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\dsp1.obj" : $(SOURCE) $(DEP_CPP_DSP1_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_DSP1_=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\dsp1.h"\
	".\source\dsp1emu.c"\
	".\source\dsp2emu.c"\
	".\source\dsp4.h"\
	".\source\dsp4emu.c"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\dsp1.obj" : $(SOURCE) $(DEP_CPP_DSP1_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\dsp1.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\dsp4.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\font.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\fxemu.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\fxemu.obj" : $(SOURCE) $(DEP_CPP_FXEMU) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_FXEMU=\
	".\source\65c816.h"\
	".\source\fxemu.h"\
	".\source\fxinst.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_FXEMU=\
	".\copyright"\
	

"$(INTDIR)\fxemu.obj" : $(SOURCE) $(DEP_CPP_FXEMU) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_FXEMU=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\fxemu.h"\
	".\source\fxinst.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\fxemu.obj" : $(SOURCE) $(DEP_CPP_FXEMU) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_FXEMU=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\fxemu.h"\
	".\source\fxinst.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\fxemu.obj" : $(SOURCE) $(DEP_CPP_FXEMU) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\fxemu.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\fxinst.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\fxinst.obj" : $(SOURCE) $(DEP_CPP_FXINS) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_FXINS=\
	".\source\65c816.h"\
	".\source\fxemu.h"\
	".\source\fxinst.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_FXINS=\
	".\copyright"\
	

"$(INTDIR)\fxinst.obj" : $(SOURCE) $(DEP_CPP_FXINS) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_FXINS=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\fxemu.h"\
	".\source\fxinst.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\fxinst.obj" : $(SOURCE) $(DEP_CPP_FXINS) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_FXINS=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\fxemu.h"\
	".\source\fxinst.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\fxinst.obj" : $(SOURCE) $(DEP_CPP_FXINS) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\fxinst.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\getset.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\getset.obj" : $(SOURCE) $(DEP_CPP_GETSE) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_GETSE=\
	".\source\65c816.h"\
	".\source\cpuexec.h"\
	".\source\dsp1.h"\
	".\source\memmap.h"\
	".\source\obc1.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\seta.h"\
	".\source\snes9x.h"\
	".\source\spc7110.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_GETSE=\
	".\copyright"\
	

"$(INTDIR)\getset.obj" : $(SOURCE) $(DEP_CPP_GETSE) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_GETSE=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\cpuexec.h"\
	".\source\dsp1.h"\
	".\source\memmap.h"\
	".\source\obc1.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\seta.h"\
	".\source\snes9x.h"\
	".\source\spc7110.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\getset.obj" : $(SOURCE) $(DEP_CPP_GETSE) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_GETSE=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\cpuexec.h"\
	".\source\dsp1.h"\
	".\source\memmap.h"\
	".\source\obc1.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\seta.h"\
	".\source\snes9x.h"\
	".\source\spc7110.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\getset.obj" : $(SOURCE) $(DEP_CPP_GETSE) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\gfx.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\gfx.obj" : $(SOURCE) $(DEP_CPP_GFX_C) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_GFX_C=\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cheats.h"\
	".\source\cpuexec.h"\
	".\source\display.h"\
	".\source\gfx.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\snes9x.h"\
	".\source\spc700.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_GFX_C=\
	".\copyright"\
	

"$(INTDIR)\gfx.obj" : $(SOURCE) $(DEP_CPP_GFX_C) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_GFX_C=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cheats.h"\
	".\source\cpuexec.h"\
	".\source\display.h"\
	".\source\gfx.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\snes9x.h"\
	".\source\spc700.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\gfx.obj" : $(SOURCE) $(DEP_CPP_GFX_C) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_GFX_C=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cheats.h"\
	".\source\cpuexec.h"\
	".\source\display.h"\
	".\source\gfx.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\snes9x.h"\
	".\source\spc700.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\gfx.obj" : $(SOURCE) $(DEP_CPP_GFX_C) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\gfx.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\globals.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\globals.obj" : $(SOURCE) $(DEP_CPP_GLOBA) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_GLOBA=\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cheats.h"\
	".\source\cpuexec.h"\
	".\source\dma.h"\
	".\source\dsp1.h"\
	".\source\fxemu.h"\
	".\source\gfx.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\snes9x.h"\
	".\source\soundux.h"\
	".\source\spc700.h"\
	".\source\spc7110.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_GLOBA=\
	".\copyright"\
	

"$(INTDIR)\globals.obj" : $(SOURCE) $(DEP_CPP_GLOBA) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_GLOBA=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cheats.h"\
	".\source\cpuexec.h"\
	".\source\dma.h"\
	".\source\dsp1.h"\
	".\source\fxemu.h"\
	".\source\gfx.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\snes9x.h"\
	".\source\soundux.h"\
	".\source\spc700.h"\
	".\source\spc7110.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\globals.obj" : $(SOURCE) $(DEP_CPP_GLOBA) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_GLOBA=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cheats.h"\
	".\source\cpuexec.h"\
	".\source\dma.h"\
	".\source\dsp1.h"\
	".\source\fxemu.h"\
	".\source\gfx.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\snes9x.h"\
	".\source\soundux.h"\
	".\source\spc700.h"\
	".\source\spc7110.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\globals.obj" : $(SOURCE) $(DEP_CPP_GLOBA) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\memmap.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\memmap.obj" : $(SOURCE) $(DEP_CPP_MEMMA) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_MEMMA=\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cheats.h"\
	".\source\cpuexec.h"\
	".\source\display.h"\
	".\source\dsp1.h"\
	".\source\fxemu.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\sdd1.h"\
	".\source\seta.h"\
	".\source\snes9x.h"\
	".\source\spc700.h"\
	".\source\spc7110.h"\
	".\source\srtc.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_MEMMA=\
	".\copyright"\
	

"$(INTDIR)\memmap.obj" : $(SOURCE) $(DEP_CPP_MEMMA) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_MEMMA=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cheats.h"\
	".\source\cpuexec.h"\
	".\source\display.h"\
	".\source\dsp1.h"\
	".\source\fxemu.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\sdd1.h"\
	".\source\seta.h"\
	".\source\snes9x.h"\
	".\source\spc700.h"\
	".\source\spc7110.h"\
	".\source\srtc.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\memmap.obj" : $(SOURCE) $(DEP_CPP_MEMMA) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_MEMMA=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cheats.h"\
	".\source\cpuexec.h"\
	".\source\display.h"\
	".\source\dsp1.h"\
	".\source\fxemu.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\sdd1.h"\
	".\source\seta.h"\
	".\source\snes9x.h"\
	".\source\spc700.h"\
	".\source\spc7110.h"\
	".\source\srtc.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\memmap.obj" : $(SOURCE) $(DEP_CPP_MEMMA) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\memmap.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\missing.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\obc1.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\obc1.obj" : $(SOURCE) $(DEP_CPP_OBC1_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_OBC1_=\
	".\source\65c816.h"\
	".\source\memmap.h"\
	".\source\obc1.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_OBC1_=\
	".\copyright"\
	

"$(INTDIR)\obc1.obj" : $(SOURCE) $(DEP_CPP_OBC1_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_OBC1_=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\memmap.h"\
	".\source\obc1.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\obc1.obj" : $(SOURCE) $(DEP_CPP_OBC1_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_OBC1_=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\memmap.h"\
	".\source\obc1.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\obc1.obj" : $(SOURCE) $(DEP_CPP_OBC1_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\obc1.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\pixform.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\port.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\ppu.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\ppu.obj" : $(SOURCE) $(DEP_CPP_PPU_C) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_PPU_C=\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cpuexec.h"\
	".\source\display.h"\
	".\source\dma.h"\
	".\source\fxemu.h"\
	".\source\fxinst.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\sdd1.h"\
	".\source\snes9x.h"\
	".\source\spc700.h"\
	".\source\spc7110.h"\
	".\source\srtc.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_PPU_C=\
	".\copyright"\
	

"$(INTDIR)\ppu.obj" : $(SOURCE) $(DEP_CPP_PPU_C) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_PPU_C=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cpuexec.h"\
	".\source\display.h"\
	".\source\dma.h"\
	".\source\fxemu.h"\
	".\source\fxinst.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\sdd1.h"\
	".\source\snes9x.h"\
	".\source\spc700.h"\
	".\source\spc7110.h"\
	".\source\srtc.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\ppu.obj" : $(SOURCE) $(DEP_CPP_PPU_C) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_PPU_C=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cpuexec.h"\
	".\source\display.h"\
	".\source\dma.h"\
	".\source\fxemu.h"\
	".\source\fxinst.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\sdd1.h"\
	".\source\snes9x.h"\
	".\source\spc700.h"\
	".\source\spc7110.h"\
	".\source\srtc.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\ppu.obj" : $(SOURCE) $(DEP_CPP_PPU_C) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\ppu.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\sa1.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\sa1.obj" : $(SOURCE) $(DEP_CPP_SA1_C) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_SA1_C=\
	".\source\65c816.h"\
	".\source\cpuexec.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_SA1_C=\
	".\copyright"\
	

"$(INTDIR)\sa1.obj" : $(SOURCE) $(DEP_CPP_SA1_C) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_SA1_C=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\cpuexec.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\sa1.obj" : $(SOURCE) $(DEP_CPP_SA1_C) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_SA1_C=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\cpuexec.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\sa1.obj" : $(SOURCE) $(DEP_CPP_SA1_C) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\sa1.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\sa1cpu.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\sa1cpu.obj" : $(SOURCE) $(DEP_CPP_SA1CP) "$(INTDIR)"\
 ".\source\cpuops.c"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_SA1CP=\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cpuaddr.h"\
	".\source\cpuexec.h"\
	".\source\cpumacro.h"\
	".\source\cpuops.c"\
	".\source\cpuops.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\snes9x.h"\
	".\source\spc700.h"\
	".\source\spc7110.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_SA1CP=\
	".\copyright"\
	

"$(INTDIR)\sa1cpu.obj" : $(SOURCE) $(DEP_CPP_SA1CP) "$(INTDIR)"\
 ".\source\cpuops.c"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_SA1CP=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cpuaddr.h"\
	".\source\cpuexec.h"\
	".\source\cpumacro.h"\
	".\source\cpuops.c"\
	".\source\cpuops.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\snes9x.h"\
	".\source\spc700.h"\
	".\source\spc7110.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\sa1cpu.obj" : $(SOURCE) $(DEP_CPP_SA1CP) "$(INTDIR)"\
 ".\source\cpuops.c"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_SA1CP=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cpuaddr.h"\
	".\source\cpuexec.h"\
	".\source\cpumacro.h"\
	".\source\cpuops.c"\
	".\source\cpuops.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\snes9x.h"\
	".\source\spc700.h"\
	".\source\spc7110.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\sa1cpu.obj" : $(SOURCE) $(DEP_CPP_SA1CP) "$(INTDIR)"\
 ".\source\cpuops.c"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\sar.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\sdd1.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\sdd1.obj" : $(SOURCE) $(DEP_CPP_SDD1_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_SDD1_=\
	".\source\65c816.h"\
	".\source\display.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\sdd1.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_SDD1_=\
	".\copyright"\
	

"$(INTDIR)\sdd1.obj" : $(SOURCE) $(DEP_CPP_SDD1_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_SDD1_=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\display.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\sdd1.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\sdd1.obj" : $(SOURCE) $(DEP_CPP_SDD1_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_SDD1_=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\display.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\sdd1.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\sdd1.obj" : $(SOURCE) $(DEP_CPP_SDD1_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\sdd1.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\sdd1emu.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\sdd1emu.obj" : $(SOURCE) $(DEP_CPP_SDD1E) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_SDD1E=\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\sdd1emu.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_SDD1E=\
	".\copyright"\
	

"$(INTDIR)\sdd1emu.obj" : $(SOURCE) $(DEP_CPP_SDD1E) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_SDD1E=\
	".\copyright"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\sdd1emu.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\sdd1emu.obj" : $(SOURCE) $(DEP_CPP_SDD1E) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_SDD1E=\
	".\copyright"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\sdd1emu.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\sdd1emu.obj" : $(SOURCE) $(DEP_CPP_SDD1E) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\sdd1emu.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\seta.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\seta.obj" : $(SOURCE) $(DEP_CPP_SETA_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_SETA_=\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\seta.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_SETA_=\
	".\copyright"\
	

"$(INTDIR)\seta.obj" : $(SOURCE) $(DEP_CPP_SETA_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_SETA_=\
	".\copyright"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\seta.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\seta.obj" : $(SOURCE) $(DEP_CPP_SETA_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_SETA_=\
	".\copyright"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\seta.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\seta.obj" : $(SOURCE) $(DEP_CPP_SETA_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\seta.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\seta010.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\seta010.obj" : $(SOURCE) $(DEP_CPP_SETA0) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_SETA0=\
	".\source\65c816.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\seta.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_SETA0=\
	".\copyright"\
	

"$(INTDIR)\seta010.obj" : $(SOURCE) $(DEP_CPP_SETA0) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_SETA0=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\seta.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\seta010.obj" : $(SOURCE) $(DEP_CPP_SETA0) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_SETA0=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\seta.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\seta010.obj" : $(SOURCE) $(DEP_CPP_SETA0) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\seta011.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\seta011.obj" : $(SOURCE) $(DEP_CPP_SETA01) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_SETA01=\
	".\source\65c816.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\seta.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_SETA01=\
	".\copyright"\
	

"$(INTDIR)\seta011.obj" : $(SOURCE) $(DEP_CPP_SETA01) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_SETA01=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\seta.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\seta011.obj" : $(SOURCE) $(DEP_CPP_SETA01) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_SETA01=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\seta.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\seta011.obj" : $(SOURCE) $(DEP_CPP_SETA01) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\seta018.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\seta018.obj" : $(SOURCE) $(DEP_CPP_SETA018) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_SETA018=\
	".\source\65c816.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\seta.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_SETA018=\
	".\copyright"\
	

"$(INTDIR)\seta018.obj" : $(SOURCE) $(DEP_CPP_SETA018) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_SETA018=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\seta.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\seta018.obj" : $(SOURCE) $(DEP_CPP_SETA018) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_SETA018=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\seta.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\seta018.obj" : $(SOURCE) $(DEP_CPP_SETA018) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\snes9x.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\soundux.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\soundux.obj" : $(SOURCE) $(DEP_CPP_SOUND) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_SOUND=\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cpuexec.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\snes9x.h"\
	".\source\soundux.h"\
	".\source\spc700.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_SOUND=\
	".\copyright"\
	

"$(INTDIR)\soundux.obj" : $(SOURCE) $(DEP_CPP_SOUND) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_SOUND=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cpuexec.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\snes9x.h"\
	".\source\soundux.h"\
	".\source\spc700.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\soundux.obj" : $(SOURCE) $(DEP_CPP_SOUND) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_SOUND=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cpuexec.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\snes9x.h"\
	".\source\soundux.h"\
	".\source\spc700.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\soundux.obj" : $(SOURCE) $(DEP_CPP_SOUND) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\soundux.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\spc700.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\spc700.obj" : $(SOURCE) $(DEP_CPP_SPC70) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_SPC70=\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\apumem.h"\
	".\source\cpuexec.h"\
	".\source\display.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\snes9x.h"\
	".\source\spc700.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_SPC70=\
	".\copyright"\
	

"$(INTDIR)\spc700.obj" : $(SOURCE) $(DEP_CPP_SPC70) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_SPC70=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\apumem.h"\
	".\source\cpuexec.h"\
	".\source\display.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\snes9x.h"\
	".\source\spc700.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\spc700.obj" : $(SOURCE) $(DEP_CPP_SPC70) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_SPC70=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\apumem.h"\
	".\source\cpuexec.h"\
	".\source\display.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\snes9x.h"\
	".\source\spc700.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\spc700.obj" : $(SOURCE) $(DEP_CPP_SPC70) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\spc700.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\spc7110.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\spc7110.obj" : $(SOURCE) $(DEP_CPP_SPC71) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_SPC71=\
	".\source\65c816.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\spc7110.h"\
	".\source\spc7110dec.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_SPC71=\
	".\copyright"\
	

"$(INTDIR)\spc7110.obj" : $(SOURCE) $(DEP_CPP_SPC71) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_SPC71=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\spc7110.h"\
	".\source\spc7110dec.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\spc7110.obj" : $(SOURCE) $(DEP_CPP_SPC71) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_SPC71=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\spc7110.h"\
	".\source\spc7110dec.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\spc7110.obj" : $(SOURCE) $(DEP_CPP_SPC71) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\spc7110.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\spc7110dec.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\spc7110dec.obj" : $(SOURCE) $(DEP_CPP_SPC711) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_SPC711=\
	".\source\65c816.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\spc7110dec.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_SPC711=\
	".\copyright"\
	

"$(INTDIR)\spc7110dec.obj" : $(SOURCE) $(DEP_CPP_SPC711) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_SPC711=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\spc7110dec.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\spc7110dec.obj" : $(SOURCE) $(DEP_CPP_SPC711) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_SPC711=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\spc7110dec.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\spc7110dec.obj" : $(SOURCE) $(DEP_CPP_SPC711) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\spc7110dec.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\srtc.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\srtc.obj" : $(SOURCE) $(DEP_CPP_SRTC_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_SRTC_=\
	".\source\65c816.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\srtc.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	
NODEP_CPP_SRTC_=\
	".\copyright"\
	

"$(INTDIR)\srtc.obj" : $(SOURCE) $(DEP_CPP_SRTC_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_SRTC_=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\srtc.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\srtc.obj" : $(SOURCE) $(DEP_CPP_SRTC_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_SRTC_=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\snes9x.h"\
	".\source\srtc.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\srtc.obj" : $(SOURCE) $(DEP_CPP_SRTC_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\srtc.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\stdint.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\tile.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\tile.obj" : $(SOURCE) $(DEP_CPP_TILE_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_TILE_=\
	".\source\65c816.h"\
	".\source\display.h"\
	".\source\gfx.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	".\source\tile.h"\
	".\sys\types.h"\
	
NODEP_CPP_TILE_=\
	".\copyright"\
	

"$(INTDIR)\tile.obj" : $(SOURCE) $(DEP_CPP_TILE_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_TILE_=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\display.h"\
	".\source\gfx.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	".\source\tile.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\tile.obj" : $(SOURCE) $(DEP_CPP_TILE_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_TILE_=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\display.h"\
	".\source\gfx.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\snes9x.h"\
	".\source\stdint.h"\
	".\source\tile.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\tile.obj" : $(SOURCE) $(DEP_CPP_TILE_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\source\tile.h

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=.\win32main.c

!IF  "$(CFG)" == "snes9xBare - Win32 Release"

"$(INTDIR)\win32main.obj" : $(SOURCE) $(DEP_CPP_WIN32) "$(INTDIR)"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 Debug"

DEP_CPP_WIN32=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cheats.h"\
	".\source\cpuexec.h"\
	".\source\display.h"\
	".\source\gfx.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\snes9x.h"\
	".\source\soundux.h"\
	".\source\spc700.h"\
	".\source\spc7110.h"\
	".\source\srtc.h"\
	".\source\stdint.h"\
	".\sys\types.h"\
	

"$(INTDIR)\win32main.obj" : $(SOURCE) $(DEP_CPP_WIN32) "$(INTDIR)"

!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) Debug"

DEP_CPP_WIN32=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cheats.h"\
	".\source\cpuexec.h"\
	".\source\display.h"\
	".\source\gfx.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\snes9x.h"\
	".\source\soundux.h"\
	".\source\spc700.h"\
	".\source\spc7110.h"\
	".\source\srtc.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\win32main.obj" : $(SOURCE) $(DEP_CPP_WIN32) "$(INTDIR)"


!ELSEIF  "$(CFG)" == "snes9xBare - Win32 (PPC) ReleasePPC"

DEP_CPP_WIN32=\
	".\copyright"\
	".\source\65c816.h"\
	".\source\apu.h"\
	".\source\apu_blargg.h"\
	".\source\cheats.h"\
	".\source\cpuexec.h"\
	".\source\display.h"\
	".\source\gfx.h"\
	".\source\memmap.h"\
	".\source\pixform.h"\
	".\source\port.h"\
	".\source\ppu.h"\
	".\source\sa1.h"\
	".\source\snes9x.h"\
	".\source\soundux.h"\
	".\source\spc700.h"\
	".\source\spc7110.h"\
	".\source\srtc.h"\
	".\source\stdint.h"\
	{$(INCLUDE)}"\sys\types.h"\
	

"$(INTDIR)\win32main.obj" : $(SOURCE) $(DEP_CPP_WIN32) "$(INTDIR)"


!ENDIF 

# End Source File
# End Target
# End Project
################################################################################
