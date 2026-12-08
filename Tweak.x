#import <UIKit/UIKit.h>
#import <substrate.h>
#import <mach-o/dyld.h>

static BOOL hileAktif = NO;

@interface KendiMenum : NSObject
+ (void)menuyuOlustur;
@end

@implementation KendiMenum
+ (void)menuyuOlustur {
    UIWindow *pencere = nil;
    for (UIWindowScene *scene in [UIApplication sharedApplication].connectedScenes) {
        if (scene.activationState == UISceneActivationStateForegroundActive) {
            for (UIWindow *w in scene.windows) {
                if (w.isKeyWindow) { pencere = w; break; }
            }
        }
    }
    if (!pencere) pencere = [UIApplication sharedApplication].windows.firstObject;
    if (!pencere) return;

    UIButton *buton = [UIButton buttonWithType:UIButtonTypeCustom];
    buton.frame = CGRectMake(40, 120, 120, 42);
    buton.backgroundColor = [UIColor colorWithRed:0.85 green:0.15 blue:0.15 alpha:0.9];
    buton.layer.cornerRadius = 12;
    buton.layer.borderWidth = 1.5;
    buton.layer.borderColor = [UIColor whiteColor].CGColor;
    [buton setTitle:@"Hile: KAPALI" forState:UIControlStateNormal];
    buton.titleLabel.font = [UIFont boldSystemFontOfSize:13];

    [buton addTarget:self action:@selector(butonaBasildi:) forControlEvents:UIControlEventTouchUpInside];

    UIPanGestureRecognizer *surukle = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(butonSuruklendi:)];
    [buton addGestureRecognizer:surukle];

    [pencere addSubview:buton];
}

+ (void)butonaBasildi:(UIButton *)sender {
    hileAktif = !hileAktif;
    if (hileAktif) {
        [sender setTitle:@"Hile: ACIK" forState:UIControlStateNormal];
        sender.backgroundColor = [UIColor colorWithRed:0.1 green:0.75 blue:0.25 alpha:0.9];
    } else {
        [sender setTitle:@"Hile: KAPALI" forState:UIControlStateNormal];
        sender.backgroundColor = [UIColor colorWithRed:0.85 green:0.15 blue:0.15 alpha:0.9];
    }
}

+ (void)butonSuruklendi:(UIPanGestureRecognizer *)pan {
    UIView *buton = pan.view;
    CGPoint fark = [pan translationInView:buton.superview];
    buton.center = CGPointMake(buton.center.x + fark.x, buton.center.y + fark.y);
    [pan setTranslation:CGPointZero inView:buton.superview];
}
@end

%ctor {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(3.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [KendiMenum menuyuOlustur];
    });
}
