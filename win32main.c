#include "copyright"
#include "source/snes9x.h"
#include "source/soundux.h"
#include "source/memmap.h"
#include "source/apu.h"
#include "source/cheats.h"
#include "source/display.h"
#include "source/gfx.h"
#include "source/cpuexec.h"
#include "source/spc7110.h"
#include "source/srtc.h"
#include "source/sa1.h"
#include <windows.h>
#include <stdio.h>

bool overclock_cycles = false;
bool reduce_sprite_flicker = false;
int one_c, slow_one_c, two_c;
#define AUDIO_SAMPLE_RATE       32040

bool S9xReadMousePosition(int32_t which1, int32_t* x, int32_t* y, uint32_t* buttons)
{
   (void) which1;
   (void) x;
   (void) y;
   (void) buttons;
   return false;
}

bool S9xReadSuperScopePosition(int32_t* x, int32_t* y, uint32_t* buttons)
{
   (void) x;
   (void) y;
   (void) buttons;
   return true;
}

bool JustifierOffscreen(void)
{
   return false;
}

void JustifierButtons(uint32_t* justifiers)
{
   (void) justifiers;
}

uint32_t keys;

uint32_t S9xReadJoypad(int32_t port)
{
	//(void) port; //todo unstub this
	if (port == 0)
	{
		return keys;
	}
	return 0;
}

//taken from libretro
static void init_sfc_setting(void)
{
   memset(&Settings, 0, sizeof(Settings));
   Settings.JoystickEnabled = false;
   Settings.SoundPlaybackRate = AUDIO_SAMPLE_RATE;
#ifdef USE_BLARGG_APU
   Settings.SoundInputRate = AUDIO_SAMPLE_RATE;
#endif
   Settings.CyclesPercentage = 100;

   Settings.DisableSoundEcho = false;
   Settings.InterpolatedSound = true;
   Settings.APUEnabled = true;

   Settings.H_Max = SNES_CYCLES_PER_SCANLINE;
   Settings.FrameTimePAL = 20000;
   Settings.FrameTimeNTSC = 16667;
   Settings.DisableMasterVolume = false;
   Settings.Mouse = true;
   Settings.SuperScope = true;
   Settings.MultiPlayer5 = true;
   Settings.ControllerOption = SNES_JOYPAD;
#ifdef USE_BLARGG_APU
   Settings.SoundSync = false;
#endif
   Settings.ApplyCheats = true;
   Settings.HBlankStart = (256 * Settings.H_Max) / SNES_HCOUNTER_MAX;
}

void S9xInitDisplay(void)
{
   int32_t h = IMAGE_HEIGHT;
   int32_t safety = 32;

   GFX.Pitch = IMAGE_WIDTH;
#ifdef DS2_DMA
   GFX.Screen_buffer = (uint8_t *) AlignedMalloc(GFX.Pitch * h + safety, 32, &PtrAdj.GFXScreen);
#elif defined(_3DS)
   safety = 0x80;
   GFX.Screen_buffer = (uint8_t *) linearMemAlign(GFX.Pitch * h + safety, 0x80);
#else
   GFX.Screen_buffer = (uint8_t *) malloc(GFX.Pitch * h + safety);
#endif
   GFX.SubScreen_buffer = (uint8_t *) malloc(GFX.Pitch * h + safety);
   GFX.ZBuffer_buffer = (uint8_t *) malloc((GFX.Pitch >> 1) * h + safety);
   GFX.SubZBuffer_buffer = (uint8_t *) malloc((GFX.Pitch >> 1) * h + safety);

   GFX.Screen = GFX.Screen_buffer + safety;
   GFX.SubScreen = GFX.SubScreen_buffer + safety;
   GFX.ZBuffer = GFX.ZBuffer_buffer + safety;
   GFX.SubZBuffer = GFX.SubZBuffer_buffer + safety;

   GFX.Delta = (GFX.SubScreen - GFX.Screen) >> 1;
}

#ifdef USE_BLARGG_APU
static void S9xAudioCallback(void)
{
}
#endif

void snes9xInit()
{
	init_sfc_setting();
	S9xInitMemory();
	S9xInitAPU();
	S9xInitDisplay();
	S9xInitGFX();
#ifdef USE_BLARGG_APU
   S9xInitSound(0, 0); /* Use default values */
   S9xSetSamplesAvailableCallback(S9xAudioCallback);
#else
   S9xInitSound();
#endif
   CPU.SaveStateVersion = 0;
}

bool load_romgame(const char* filename)
{
	FILE* fptr;
	uint32_t filesize;
	char* fileContents;
	CPU.Flags = 0;

	fptr = fopen(filename, "r");
	if (fptr == NULL)
		return false;

	//get file size
	fseek(fptr, 0L, SEEK_END);
	filesize = ftell(fptr);
	fseek(fptr, 0L, SEEK_SET);

	//read out the contents
	fileContents = malloc(filesize);
	fread(fileContents, 1, filesize, fptr);

	if (!LoadROM(fileContents, filesize))
		return false;

	//we can safely free because the file gets copied to another buffer
	free(fileContents);

	Settings.FrameTime = (Settings.PAL ? Settings.FrameTimePAL : Settings.FrameTimeNTSC);

	#ifndef USE_BLARGG_APU
	S9xSetPlaybackRate(Settings.SoundPlaybackRate);
	#endif
	return true;
}

//placeholder crap
/*
void S9xResetAPU() {}
uint8_t S9xFixEnvelope(uint32_t) {}
void S9xGetAPUDSP() {}
void S9xSetAPUControl() {}
void SetAPUDSP() {}
bool S9xInitAPU() {}
*/

#define DISPLAY_WIDTH 256
#define DISPLAY_HEIGHT 224

//win32 stuff
#define IDM_LOADGAME 1
#define IDM_LOADGAMETEXT "&Load game"

HINSTANCE hInst;
char const* szTitle = "win32 emerald";
char const* szWindowClass = "pokeemerald";
HWND ghwnd;


void AddMenus(HWND hwnd) 
{
    HMENU hMenubar;
    HMENU hMenu;
    HMENU hMenuFps;

    hMenubar = CreateMenu();
    hMenu = CreateMenu();

    AppendMenuA(hMenu, MF_STRING, IDM_LOADGAME, IDM_LOADGAMETEXT);

    AppendMenuA(hMenubar, MF_POPUP, (UINT*) hMenu, "&File");
    SetMenu(hwnd, hMenubar);
}

LRESULT CALLBACK WndProc(HWND hWnd, UINT message, WPARAM wParam, LPARAM lParam)
{
    int wmId, wmEvent;
    PAINTSTRUCT ps;
    HDC hdc;

    switch (message)
    {
    case WM_CREATE:
        AddMenus(hWnd);
        break;
    case WM_PAINT:
        hdc = BeginPaint(hWnd, &ps);
        EndPaint(hWnd, &ps);
        break;
    case WM_DESTROY:
        ExitProcess(1);
        break;
    case WM_KEYDOWN:
        switch(wParam)
        {
            case 'X':
                keys |= SNES_B_MASK;
                break;
            case 'A':
                keys |= SNES_A_MASK;
                break;
            case 'Z':
                keys |= SNES_Y_MASK;
                break;
            case 'S':
                keys |= SNES_X_MASK;
                break;
            case 'Q':
                keys |= SNES_TL_MASK;
                break;
            case 'W':
                keys |= SNES_TR_MASK;
                break;
            case VK_UP:
                keys |= SNES_UP_MASK;
                break;
            case VK_DOWN:
                keys |= SNES_DOWN_MASK;
                break;
            case VK_RIGHT:
                keys |= SNES_RIGHT_MASK;
                break;
            case VK_LEFT:
                keys |= SNES_LEFT_MASK;
                break;
            case VK_RETURN:
                keys |= SNES_START_MASK;
                break;
            case VK_SHIFT:
                keys |= SNES_SELECT_MASK;
                break;
        }
        break;
    case WM_KEYUP:
        switch(wParam)
        {
            case 'X':
                keys &= ~SNES_B_MASK;
                break;
            case 'A':
                keys &= ~SNES_A_MASK;
                break;
            case 'Z':
                keys &= ~SNES_Y_MASK;
                break;
            case 'S':
                keys &= ~SNES_X_MASK;
                break;
            case 'Q':
                keys &= ~SNES_TL_MASK;
                break;
            case 'W':
                keys &= ~SNES_TR_MASK;
                break;
            case VK_UP:
                keys &= ~SNES_UP_MASK;
                break;
            case VK_DOWN:
                keys &= ~SNES_DOWN_MASK;
                break;
            case VK_RIGHT:
                keys &= ~SNES_RIGHT_MASK;
                break;
            case VK_LEFT:
                keys &= ~SNES_LEFT_MASK;
                break;
            case VK_RETURN:
                keys &= ~SNES_START_MASK;
                break;
            case VK_SHIFT:
                keys &= ~SNES_SELECT_MASK;
				break;
        }
        break;
        
    default:
        return DefWindowProcA(hWnd, message, wParam, lParam);
    }
    return 0;
}

ATOM MyRegisterClass(HINSTANCE hInstance)
{
    WNDCLASS wcex;
    
    memset(&wcex, 0, sizeof(WNDCLASS));

    wcex.style          = CS_HREDRAW | CS_VREDRAW;
    wcex.lpfnWndProc    = WndProc;
    wcex.cbClsExtra     = 0;
    wcex.cbWndExtra     = 0;
    wcex.hInstance      = hInstance;
    wcex.hCursor        = LoadCursorA(NULL, IDC_ARROW);
    wcex.hbrBackground  = (HBRUSH)(COLOR_WINDOW+1);
    wcex.lpszClassName  = szWindowClass;

    return RegisterClassA(&wcex);
}

BOOL InitInstance(HINSTANCE hInstance, int nCmdShow)
{
    HWND hWnd;
    RECT winSize = {0, 0, DISPLAY_WIDTH, DISPLAY_HEIGHT};

    hInst = hInstance; // Store instance handle in our global variable
    
    AdjustWindowRectEx(&winSize, WS_OVERLAPPEDWINDOW, TRUE, WS_EX_OVERLAPPEDWINDOW);

    ghwnd = CreateWindowExA(WS_EX_OVERLAPPEDWINDOW, szWindowClass, szTitle, WS_OVERLAPPEDWINDOW,
    CW_USEDEFAULT, CW_USEDEFAULT, winSize.right - winSize.left, winSize.bottom - winSize.top, NULL, NULL, hInstance, NULL);

    if (!ghwnd)
    {
        return FALSE;
    }

    ShowWindow(ghwnd, nCmdShow);
    UpdateWindow(ghwnd);

    return TRUE;
}

uint16_t* lpBitmapBits;
HDC window_hdc;
HDC hdc_bmp;

void win32CreateBitmap()
{
    BITMAPINFO bmi = {0};
	HBITMAP hbm;
	HGDIOBJ oldbmp;
    hdc_bmp = CreateCompatibleDC(NULL);

    bmi.bmiHeader.biSize = sizeof(BITMAPINFOHEADER);
    bmi.bmiHeader.biWidth = DISPLAY_WIDTH;
    bmi.bmiHeader.biHeight = -DISPLAY_HEIGHT;
    bmi.bmiHeader.biPlanes = 1;
    bmi.bmiHeader.biBitCount = 16;
    bmi.bmiHeader.biCompression = BI_RGB;

    hbm = CreateDIBSection(hdc_bmp, &bmi, DIB_RGB_COLORS, (void**)&lpBitmapBits, NULL, NULL);
    oldbmp = SelectObject(hdc_bmp, hbm); 
}

int main(const int argc, const char** argv)
{
	//win32 message vars
    MSG msg;
    HACCEL hAccelTable;
    HINSTANCE hInstance = GetModuleHandle(NULL);
	int nCmdShow = 1;
	//framerate stuff
	__int64 ticksPerSec;
	__int64 ticksPerFrameTime;
	__int64 nextFrameTime;
	LARGE_INTEGER largeint;

	//check args
	#ifndef hardcodedRomPath
	if (argc < 2)
	{
		MessageBoxA(0, "Not enough arguments!", "Error", 0);
		return 0;
	}
	#endif
	//setup timer stuff
	QueryPerformanceFrequency(&largeint);
	ticksPerFrameTime = largeint.QuadPart/60;
	QueryPerformanceCounter(&largeint);
	nextFrameTime = largeint.QuadPart;

	//win32 begin
	MyRegisterClass(hInstance);

    // Perform application initialization:
    if (!InitInstance (hInstance, nCmdShow))
    {
        printf("Creating win32 window failed!\n");
        return FALSE;
    }

    window_hdc = GetDC(ghwnd);
    win32CreateBitmap();

	//init snes9x core
	snes9xInit();
	Settings.HardDisableAudio = true;
	#ifdef hardcodedRomPath
	if (!load_romgame("D:\\NT_x86's\\workspace\\coding\\snes9x2005-master\\snes9xbare\\Debug\\rom.smc"))
	#else
	if (!load_romgame(argv[1]))
	#endif
	{
		MessageBoxA(0, "Failed to open the rom!", "Error", 0);
		return 0;
	}

	while (1)
	{

        if (PeekMessageA(&msg, NULL, 0, 0, PM_REMOVE))
        {
            TranslateMessage(&msg);
            DispatchMessageA(&msg);
        }
		else
		{
			QueryPerformanceCounter(&largeint);
			//if (largeint.QuadPart > nextFrameTime)
			{
				//very primitive frameskip
				//IPPU.RenderThisFrame = false;
				//S9xMainLoop();
				IPPU.RenderThisFrame = true;
				S9xMainLoop();
				//draw
				if (IPPU.RenderThisFrame)
				{
					memcpy(lpBitmapBits, GFX.Screen, DISPLAY_WIDTH*DISPLAY_HEIGHT*2);
					BitBlt(window_hdc, 0, 0, DISPLAY_WIDTH, DISPLAY_HEIGHT, hdc_bmp, 0, 0, SRCCOPY);
					InvalidateRect(ghwnd, NULL, FALSE);
				}
				//framerate stuff
				QueryPerformanceCounter(&largeint);
				nextFrameTime = largeint.QuadPart + ticksPerFrameTime;
				//nextFrameTime = GetTickCount() + frameTime;
			}
		}
	}
	return 0;
}