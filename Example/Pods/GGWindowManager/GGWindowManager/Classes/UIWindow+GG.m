//
//  UIWindow+GG.m
//  GGCommenAppFundation
//
//  Created by GG on 2022/6/1.
//  Modified on 2026/11/11：Scene相关逻辑抽离至 UIScene+GG，原有查找优先级、日志、兜底逻辑保持不变
//

#import "UIWindow+GG.h"
#import "GGWindowManager.h"
#import "GGWindowDefine.h"
#import "GGWindowLogHelper.h"
#import "UIScene+GG.h"

@implementation UIWindow (GG)

#pragma mark - Public Methods

+ (UIWindow *)getKeyWindow {
    return [self getKeyWindow:YES];
}

+ (UIWindow *)getKeyWindow:(BOOL)onlyMain {
    if (onlyMain) {
        return [self getKeyWindowWithMaxLevel:UIWindowLevelNormal];
    } else {
        return [self getKeyWindowWithMaxLevel:CGFLOAT_MAX];
    }
}

+ (UIWindow *)getKeyWindowWithMaxLevel:(CGFloat)maxLevel {
    UIApplication *app = [UIApplication sharedApplication];
    GGWindowLog(@"getKeyWindowWithMaxLevel 开始查找 maxLevel=%f", maxLevel);
    
    // 1. 优先 GGWindowManager 记录活跃Scene（最高优先级）
    UIWindowScene *activeScene = [GGWindowManager sharedInstance].currentActiveScene;
    if (activeScene) {
        GGWindowLog(@"① 记录的活跃 Scene: %@", [GGWindowLogHelper sceneDescription:activeScene]);
        if (activeScene.gg_isForegroundActive) {
            UIWindow *window = [activeScene gg_topKeyWindowWithMaxLevel:maxLevel];
            if (window) {
                GGWindowLog(@"✅ 命中①，返回: %@", [GGWindowLogHelper windowBrief:window]);
                return window;
            }
            GGWindowLog(@"⚠️ ① 未命中，Scene内无满足maxLevel的keyWindow");
        } else {
            GGWindowLog(@"⚠️ ① 记录Scene处于Background，跳过");
        }
    } else {
        GGWindowLog(@"⚠️ ① 无记录活跃Scene");
    }
    
    // 2. 兜底遍历：找前台活跃Scene
    UIWindowScene *foregroundScene = [UIWindowScene gg_firstForegroundActiveWindowScene];
    if (foregroundScene) {
        GGWindowLog(@"② 遍历拿到前台Scene：%@", [GGWindowLogHelper sceneDescription:foregroundScene]);
        UIWindow *window = [foregroundScene gg_topKeyWindowWithMaxLevel:maxLevel];
        if (window) {
            GGWindowLog(@"✅ 命中②.1 ForegroundActive 返回: %@", [GGWindowLogHelper windowBrief:window]);
            return window;
        }
        GGWindowLog(@"⚠️ ②.1 未命中");
    }
    
    // 3. 降级：遍历全部Scene（包含后台Scene）
    NSSet<UIScene *> *connectedScenes = app.connectedScenes;
    GGWindowLog(@"② 开始Scene遍历 connectedScenes.count = %lu", (unsigned long)connectedScenes.count);
    if (connectedScenes.count) {
        UIWindow *foundWindow = [self _scanAllScenes:connectedScenes maxLevel:maxLevel];
        if (foundWindow) {
            GGWindowLog(@"✅ 命中②.2 全部Scene 返回: %@", [GGWindowLogHelper windowBrief:foundWindow]);
            return foundWindow;
        }
        GGWindowLog(@"⚠️ ②.2 未命中");
    } else {
        GGWindowLog(@"⚠️ ② connectedScenes为空");
    }
    
    // 4. AppDelegate 兜底
    UIWindow *appDelWindow = [self _keyWindowFromAppDelegateWithMaxLevel:maxLevel];
    if (appDelWindow) {
        GGWindowLog(@"✅ 命中③ AppDelegate.window 返回: %@", [GGWindowLogHelper windowBrief:appDelWindow]);
        return appDelWindow;
    }
    GGWindowLog(@"⚠️ ③ AppDelegate兜底未命中");
    
    GGWindowLog(@"❌ 未找到满足maxLevel的keyWindow");
    return nil;
}

#pragma mark - Private

/// 遍历全部Scene（不区分激活状态），查找符合条件window
+ (nullable UIWindow *)_scanAllScenes:(NSSet<UIScene *> *)scenes maxLevel:(CGFloat)maxLevel {
    for (UIScene *scene in scenes) {
        if (![scene isKindOfClass:[UIWindowScene class]]) continue;
        UIWindow *w = [(UIWindowScene *)scene gg_topKeyWindowWithMaxLevel:maxLevel];
        if (w) return w;
    }
    return nil;
}

+ (UIWindow *)_keyWindowFromAppDelegateWithMaxLevel:(CGFloat)maxLevel {
    id<UIApplicationDelegate> delegate = [UIApplication sharedApplication].delegate;
    if (![delegate respondsToSelector:@selector(window)]) {
        GGWindowLog(@"AppDelegate未响应window");
        return nil;
    }
    id rawWindow = [delegate performSelector:@selector(window)];
    if (![rawWindow isKindOfClass:[UIWindow class]]) {
        GGWindowLog(@"AppDelegate.window非UIWindow");
        return nil;
    }
    UIWindow *appDelWindow = (UIWindow *)rawWindow;
    if (!appDelWindow.isKeyWindow) {
        GGWindowLog(@"AppDelegate.window不是keyWindow");
        return nil;
    }
    if (appDelWindow.windowLevel > maxLevel) {
        GGWindowLog(@"AppDelegate.window层级超出maxLevel");
        return nil;
    }
    return appDelWindow;
}

@end
