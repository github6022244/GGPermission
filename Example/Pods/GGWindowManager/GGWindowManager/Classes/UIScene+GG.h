//
//  UIScene+GG.h
//  GGWindowManager_Example
//
//  Created by GG on 2026/11/11.
//  Copyright © 2026 github6022244. All rights reserved.
//

#import <UIKit/UIKit.h>
NS_ASSUME_NONNULL_BEGIN

@interface UIScene (GG)

/// 是否前台活跃
@property (nonatomic, assign, readonly) BOOL gg_isForegroundActive;

/// 在当前Scene内部，查找符合层级上限的keyWindow
- (nullable UIWindow *)gg_topKeyWindowWithMaxLevel:(CGFloat)maxLevel;

/// 全局遍历，拿到第一个前台活跃的UIWindowScene
+ (nullable UIWindowScene *)gg_firstForegroundActiveWindowScene;

@end
NS_ASSUME_NONNULL_END

