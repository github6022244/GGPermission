//
//  UIScene+GG.m
//  GGCommenAppFundation
//
//  Created by GG on 2026/11/11.
//

#import "UIScene+GG.h"
#import "GGWindowDefine.h"
#import "GGWindowLogHelper.h"

@implementation UIScene (GG)

- (BOOL)gg_isForegroundActive {
    return self.activationState == UISceneActivationStateForegroundActive;
}

- (UIWindow *)gg_topKeyWindowWithMaxLevel:(CGFloat)maxLevel {
    if (![self isKindOfClass:[UIWindowScene class]]) return nil;
    UIWindowScene *windowScene = (UIWindowScene *)self;
    
    UIWindow *topWindow = nil;
    for (UIWindow *window in windowScene.windows) {
        if (!window.isKeyWindow) continue;
        if (window.windowLevel > maxLevel) {
            GGWindowLog(@"窗口层级超出maxLevel，跳过: %@ level=%f", [GGWindowLogHelper windowBrief:window], window.windowLevel);
            continue;
        }
        if (!topWindow || window.windowLevel > topWindow.windowLevel) {
            topWindow = window;
        }
    }
    return topWindow;
}

+ (UIWindowScene *)gg_firstForegroundActiveWindowScene {
    NSSet<UIScene *> *scenes = [UIApplication sharedApplication].connectedScenes;
    for (UIScene *scene in scenes) {
        if ([scene isKindOfClass:[UIWindowScene class]] && scene.gg_isForegroundActive) {
            return (UIWindowScene *)scene;
        }
    }
    return nil;
}

@end
