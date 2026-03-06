#import <Cocoa/Cocoa.h>

@interface AppController : NSObject
@property (strong) NSStatusItem *statusItem;
- (void)changeText:(id)sender;
@end

@implementation AppController
- (void)changeText:(id)sender {
    NSAlert *alert = [[NSAlert alloc] init];
    alert.messageText = @"Input new text";
    [alert addButtonWithTitle:@"OK"];
    [alert addButtonWithTitle:@"Cancel"];

    NSTextField *input = [[NSTextField alloc] initWithFrame:NSMakeRect(0, 0, 200, 24)];
    alert.accessoryView = input;

    [NSApp activateIgnoringOtherApps:YES];

    if ([alert runModal] == NSAlertFirstButtonReturn) {
        NSString *newText = input.stringValue;
        if (newText.length > 0) {
            self.statusItem.button.title = newText;
            NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
            [defaults setObject:newText forKey:@"MenuBarSavedText"];
        }
    }
}
@end


int main(int argc, const char * argv[]) {
    @autoreleasepool {
        NSApplication *app = [NSApplication sharedApplication];
        [app setActivationPolicy:NSApplicationActivationPolicyAccessory];

        AppController *controller = [[AppController alloc] init];

        NSStatusItem *statusItem = [[NSStatusBar systemStatusBar] statusItemWithLength:NSVariableStatusItemLength];

        NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
        NSString *savedText = [defaults stringForKey:@"MenuBarSavedText"];

        if (savedText != nil && savedText.length > 0) {
            statusItem.button.title = savedText;
        } else {
            statusItem.button.title = @"Hello!";
        }

        controller.statusItem = statusItem;

        NSMenu *menu = [[NSMenu alloc] init];

        NSMenuItem *changeItem = [[NSMenuItem alloc] initWithTitle:@"Change text" action:@selector(changeText:) keyEquivalent:@"e"];
        changeItem.target = controller;
        [menu addItem:changeItem];

        [menu addItem:[NSMenuItem separatorItem]];

        NSMenuItem *quitItem = [[NSMenuItem alloc] initWithTitle:@"Exit" action:@selector(terminate:) keyEquivalent:@"q"];
        [menu addItem:quitItem];

        statusItem.menu = menu;

        [app run];
    }
    return 0;
}