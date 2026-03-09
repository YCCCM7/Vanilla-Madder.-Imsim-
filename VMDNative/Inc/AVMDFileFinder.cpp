
#include "VMDNative.h"

IMPLEMENT_CLASS(AVMDFileFinder);

//Look for a file at a location.
void AVMDFileFinder :: execFindFileAt(FFrame& Stack, RESULT_DECL)
{
	guard(AVMDFileFinder::execFindFileAt);
    P_GET_STR(FindDir);
	P_FINISH;
	
	WIN32_FIND_DATA FindFileData;
	HANDLE hFind;
	
	hFind = FindFirstFileW(*FindDir, &FindFileData);
	
	if (hFind != INVALID_HANDLE_VALUE) 
	{
		*(BOOL*)Result = true;
	}
	else
	{
		*(BOOL*)Result = false;
	}
	
	unguardexec;
};

//Iterator for flipping through functions in sequence.
void AVMDFileFinder :: execFindNextFileAt(FFrame& Stack, RESULT_DECL)
{
	guard(AVMDFileFinder::execFindNextFileAt);
	
	P_GET_STR(InPath);
	P_GET_STR_REF(OutPath);
	P_FINISH;
	
	WIN32_FIND_DATAW wfdFindData;
	HANDLE hFindFile = FindFirstFileW(*InPath, &wfdFindData);
	BOOL bFoundAFile = hFindFile != INVALID_HANDLE_VALUE;
	
	//Uggo 1: If we found these invalid fake files, skip past them. They suck.
	if (bFoundAFile && (FString(wfdFindData.cFileName) == FString(L".") || FString(wfdFindData.cFileName) == FString(L"..")))
	{
		INT i = 0;
		do
		{
			FindNextFileW(hFindFile, &wfdFindData);
			bFoundAFile = hFindFile != INVALID_HANDLE_VALUE;
			if (i > 2)
			{
				bFoundAFile = false;
				break;
			}
			i += 1;
		}
		while (FString(wfdFindData.cFileName) == FString(L".") || FString(wfdFindData.cFileName) == FString(L".."));
	}
	
	PRE_ITERATOR;
	
	//If File A stopped being found, we're done.
	if(!bFoundAFile)
	{
	    *OutPath = FString(L"");
		Stack.Code = &Stack.Node->Script(wEndOffset + 1);
		
	    break;
	}
	
	//Hack for identifying folders easier.
	if (wfdFindData.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY)
	{
		*OutPath = FString(wfdFindData.cFileName) + FString(L".FOLDER");
	}
	else
	{
		*OutPath = FString(wfdFindData.cFileName);
	}
	bFoundAFile = FindNextFileW(hFindFile, &wfdFindData);
	
	POST_ITERATOR;
	
	unguardexec;
};

void AVMDFileFinder :: execCopyFileFrom(FFrame& Stack, RESULT_DECL)
{
	guard(AVMDFileFinder::execFindNextFileAt);
	
	P_GET_STR(CopyFrom);
	P_GET_STR(CopyTo);
	P_FINISH;
	
	WIN32_FIND_DATAW wfdFindData;
	HANDLE hFindFile = FindFirstFileW(*CopyFrom, &wfdFindData);
	BOOL bFoundAFile = hFindFile != INVALID_HANDLE_VALUE;
	BOOL bCopyWon = 0;

	if (bFoundAFile)
	{
		bCopyWon = CopyFileW(*CopyFrom, *CopyTo, false);
	}
	
	*(BOOL*)Result = bCopyWon;
	
	unguardexec;
}

void AVMDFileFinder :: execCreateFolderAt(FFrame& Stack, RESULT_DECL)
{
	guard(AVMDFileFinder::execFindNextFileAt);
	
	P_GET_STR(GenerateAt);
	P_FINISH;
	
	BOOL bCreateWon = CreateDirectoryW(*GenerateAt, NULL);
	
	*(BOOL*)Result = bCreateWon;
	
	unguardexec;
}

void AVMDFileFinder :: execGetFileLocation(FFrame& Stack, RESULT_DECL)
{
	guard(AVMDFileFinder::execGetFileLocation);
	
	P_GET_STR(CheckFile);
	P_FINISH;
	
	TCHAR Buffer[4096] = TEXT("");
	TCHAR** LPPPart = {0};
	
	BOOL bFileFound = (GetFullPathNameW(*CheckFile, 4096, Buffer, LPPPart) > 0);
	
	if (bFileFound)
	{
		*(FString*)Result = FString(Buffer);
	}
	else
	{
		*(FString*)Result = FString(L"");
	}

	unguardexec;
}

void AVMDFileFinder :: execGetLatestSaveDir(FFrame& Stack, RESULT_DECL)
{
	guard(AVMDFileFinder::execFindFileAt);
    P_GET_STR(FindDir);
	P_FINISH;
	
	WIN32_FIND_DATA FindFileData;
	HANDLE hFind;
	INT counter = 1;
	
	FindDir = FindDir + FString(L"\\Save");
	
	*(INT*)Result = 1000;
	while(counter < 1000)
	{
		FString UseDir = FString(FindDir) + FString::Printf(TEXT("%04d"), counter);
		hFind = FindFirstFileW(*UseDir, &FindFileData);
		
		if (hFind == INVALID_HANDLE_VALUE) 
		{
			GLog -> Logf(*UseDir);
			
			*(INT*)Result = counter;
			break;
		}
		counter += 1;
	}
	
	unguardexec;
}

void AVMDFileFinder :: execGetLauncherHash(FFrame& Stack, RESULT_DECL)
{
	guard(AVMDFileFinder::execGetLauncherHash);
	P_FINISH;
	
	char szPath[MAX_PATH];
	DWORD dwSize = GetModuleFileNameA(0, szPath, MAX_PATH);
	if (dwSize == 0)
	{
	}

	FILE* File = fopen(szPath, "rb");
	fseek(File, 0, SEEK_END);
	INT iSize = ftell(File);
	fseek(File, 0, SEEK_SET);

	char* Data = new char[iSize];
	fread(Data, 1, iSize, File);
	unsigned long Hash = appMemCrc(Data, iSize);
	delete Data;
	
	*(INT*)Result = Hash;

	unguardexec;
}

IMPLEMENT_FUNCTION(AVMDFileFinder,-1,execFindFileAt);
IMPLEMENT_FUNCTION(AVMDFileFinder,-1,execFindNextFileAt);
IMPLEMENT_FUNCTION(AVMDFileFinder,-1,execGetLatestSaveDir);
IMPLEMENT_FUNCTION(AVMDFileFinder,-1,execCopyFileFrom);
IMPLEMENT_FUNCTION(AVMDFileFinder,-1,execCreateFolderAt);
IMPLEMENT_FUNCTION(AVMDFileFinder,-1,execGetFileLocation);
IMPLEMENT_FUNCTION(AVMDFileFinder,-1,execGetLauncherHash);