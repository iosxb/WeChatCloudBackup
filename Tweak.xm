#import <Foundation/Foundation.h>

%hook WXGRoamBackupPackageService

- (BOOL)isOpenCloudBackup {
    (void)%orig;
    return YES;
}

%end