#import "ObjectiveCConsumer.h"
@import RTRootNavigationController;
@import RTInteractivePush;

@interface InteractivePushRootViewController : UIViewController
@property (nonatomic, strong) UIViewController *nextViewController;
@end

@implementation InteractivePushRootViewController
- (UIViewController *)rt_nextSiblingController
{
    return self.nextViewController;
}
@end

BOOL ObjectiveCConsumerSmokeTest(void)
{
    UIViewController *root = [[UIViewController alloc] init];
    RTRootNavigationController *navigation =
        [[RTRootNavigationController alloc] initWithRootViewController:root];
    UIViewController *detail = [[UIViewController alloc] init];
    [navigation pushViewController:detail animated:NO];
    detail.rt_disableInteractivePop = YES;

    return root.rt_navigationController == navigation
        && detail.rt_navigationController == navigation
        && navigation.rt_viewControllers.count == 2
        && detail.rt_disableInteractivePop;
}

BOOL ObjectiveCConsumerInteractivePushSmokeTest(void)
{
    InteractivePushRootViewController *root = [[InteractivePushRootViewController alloc] init];
    UIViewController *next = [[UIViewController alloc] init];
    root.nextViewController = next;
    RTRootNavigationController *navigation =
        [[RTRootNavigationController alloc] initWithRootViewController:root];
    UIViewController *container = navigation.topViewController;

    BOOL forwardsNextController = [container rt_nextSiblingController] == next;
    root.nextViewController = nil;
    BOOL forwardsNil = [container rt_nextSiblingController] == nil;

    [navigation loadViewIfNeeded];
    navigation.rt_enableInteractivePush = YES;
    BOOL hasPushGesture = navigation.rt_interactivePushGestureRecognizer.view == navigation.view;
    navigation.rt_enableInteractivePush = NO;

    return forwardsNextController && forwardsNil && hasPushGesture;
}
